From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rubyPackages.commonmarker: init
Date: Wed, 18 Feb 2026 08:36:23 +0000
Message-ID: <491672.patch.8bbee6c5409f@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672/commits/8bbee6c5409f37f2050764345c467bfa6094ddde
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 31f930ef1086..f968819e2ff2 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -135,6 +135,13 @@ let
     type = "gem";
     version = "12.0.0";
   };
+  rb_sys = buildRubyGem {
+    pname = "rb_sys";
+    gemName = "rb_sys";
+    source.sha256 = "1y5fjlnf5hmix54klxxh19zc7clyh16bc91x1fpfx2abic5qx5ds";
+    type = "gem";
+    version = "0.9.126";
+  };
 in
 
 {
@@ -207,6 +214,50 @@ in
     ];
   };
 
+  commonmarker =
+    attrs:
+    lib.optionalAttrs (lib.versionAtLeast attrs.version "2.0") {
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        src = stdenv.mkDerivation {
+          name = "commonmarker-${attrs.version}-src";
+          src = (buildRubyGem { inherit (attrs) gemName version source; }).src;
+          nativeBuildInputs = [ ruby ];
+          dontBuild = true;
+          unpackPhase = ''
+            ${ruby}/bin/gem unpack $src --target=unpacked
+          '';
+          installPhase = ''
+            cp -R unpacked/*/. $out
+          '';
+        };
+        hash = "sha256-jRBuyAh7eyrfK7b1jjezcUxCbkZDQjWKSjtWpfexBuY=";
+      };
+
+      dontBuild = false;
+
+      buildInputs = [ rb_sys ];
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
+        export CARGO_NET_OFFLINE=true
+      '';
+
+      postInstall = ''
+        find $out -type f -name .rustc_info.json -delete
+      '';
+    };
+
   cld3 = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ protobuf ];
