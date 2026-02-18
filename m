From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rubyPackages.prometheus-client-mmap: init
Date: Wed, 18 Feb 2026 08:36:24 +0000
Message-ID: <491672.patch.715cdf42da89@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672/commits/715cdf42da895855d8880058168473583c82226c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index f968819e2ff2..2cea54081458 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -532,6 +532,57 @@ in
     meta.mainProgram = "rbprettier";
   };
 
+  prometheus-client-mmap =
+    attrs:
+    {
+      dontBuild = false;
+      postPatch =
+        let
+          getconf = if stdenv.hostPlatform.isGnu then stdenv.cc.libc else getconf;
+        in
+        ''
+          substituteInPlace lib/prometheus/client/page_size.rb --replace "getconf" "${lib.getBin getconf}/bin/getconf"
+        '';
+    }
+    // lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0") {
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        src = stdenv.mkDerivation {
+          inherit (buildRubyGem { inherit (attrs) gemName version source; })
+            name
+            src
+            unpackPhase
+            nativeBuildInputs
+            ;
+          dontBuild = true;
+          installPhase = ''
+            cp -R ext/fast_mmaped_file_rs $out
+            rm $out/Cargo.lock
+            cp Cargo.lock $out
+          '';
+        };
+        hash = "sha256-7jqaf5RIsc9gq98WBCe3Dd3Fv2X+4echdXU1FSK/xnE=";
+      };
+
+      nativeBuildInputs = [
+        cargo
+        rustc
+        rustPlatform.cargoSetupHook
+        rustPlatform.bindgenHook
+      ];
+
+      disallowedReferences = [
+        rustc.unwrapped
+      ];
+
+      preInstall = ''
+        export CARGO_HOME="$PWD/../.cargo/"
+      '';
+
+      postInstall = ''
+        find $out -type f -name .rustc_info.json -delete
+      '';
+    };
+
   glib2 = attrs: {
     nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ DarwinTools ];
     buildInputs = [
