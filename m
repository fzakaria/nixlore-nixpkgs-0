From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt.withConfig: define pname & propagate all files using symlinkJoin
Date: Tue, 17 Feb 2026 19:36:52 +0000
Message-ID: <491479.patch.2a851809aad9@nixpkgs.nixlore.dev>
In-Reply-To: <491479@nixpkgs.nixlore.dev>
References: <491479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491479/commits/2a851809aad99af61aabaa8b25d8b0db3d576478
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/modules/wrapper.nix | 41 ++++++++++-----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/modules/wrapper.nix b/pkgs/by-name/tr/treefmt/modules/wrapper.nix
index bb5c47c76f60..d736db5b5d77 100644
--- a/pkgs/by-name/tr/treefmt/modules/wrapper.nix
+++ b/pkgs/by-name/tr/treefmt/modules/wrapper.nix
@@ -15,26 +15,23 @@
     internal = true;
   };
 
-  config.result =
-    pkgs.runCommand config.name
-      {
-        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
-        env = {
-          inherit (config) configFile;
-          binPath = lib.makeBinPath config.runtimeInputs;
-        };
-        passthru = {
-          inherit (config) runtimeInputs;
-          inherit config options;
-        };
-        inherit (config.package) meta version;
-      }
-      ''
-        mkdir -p $out/bin
-        makeWrapper \
-          ${lib.getExe config.package} \
-          $out/bin/treefmt \
-          --prefix PATH : "$binPath" \
-          --add-flags "--config-file $configFile"
-      '';
+  config.result = pkgs.symlinkJoin {
+    pname = config.name;
+    inherit (config.package) meta version;
+    nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
+    paths = [ config.package ];
+    env = {
+      inherit (config) configFile;
+      binPath = lib.makeBinPath config.runtimeInputs;
+    };
+    passthru = {
+      inherit (config) runtimeInputs;
+      inherit config options;
+    };
+    postBuild = ''
+      wrapProgram "$out/bin/treefmt" \
+        --prefix PATH : "$binPath" \
+        --add-flags "--config-file $configFile"
+    '';
+  };
 }
