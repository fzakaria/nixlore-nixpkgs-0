From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] isabelle: remove z3 as vampire dependency
Date: Mon, 05 Jan 2026 06:00:09 +0000
Message-ID: <477048.patch.1c1bf1b8daba@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048/commits/1c1bf1b8dabacac016819661592ea756b41453c5
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 49 +++++++++++++++-------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0e483c20773e..297fb7c15a3d 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -51,28 +51,33 @@ let
   # Isabelle uses a branch of vampire that is not in the normal release line
   # that adds support for higher order goals
   vampireStdenv = if stdenv.hostPlatform.isLinux then gcc14Stdenv else stdenv;
-  vampire' = (vampire.override { stdenv = vampireStdenv; }).overrideAttrs (_: {
-    pname = "vampire-for-isabelle";
-    version = "4.8";
-
-    src = fetchFromGitHub {
-      owner = "vprover";
-      repo = "vampire";
-      tag = "v4.8HO4Sledgahammer";
-      hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
-    };
-
-    patches = [ ./vampire-add-install-directive.patch ];
-
-    postInstall = ''
-      mv $out/bin/vampire_rel $out/bin/vampire
-    '';
-
-    cmakeFlags = [
-      (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
-      (lib.cmakeFeature "CMAKE_DISABLE_FIND_PACKAGE_Z3" "On")
-    ];
-  });
+  vampire' =
+    (vampire.override {
+      stdenv = vampireStdenv;
+      z3' = null;
+    }).overrideAttrs
+      (_: {
+        pname = "vampire-for-isabelle";
+        version = "4.8";
+
+        src = fetchFromGitHub {
+          owner = "vprover";
+          repo = "vampire";
+          tag = "v4.8HO4Sledgahammer";
+          hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
+        };
+
+        patches = [ ./vampire-add-install-directive.patch ];
+
+        postInstall = ''
+          mv $out/bin/vampire_rel $out/bin/vampire
+        '';
+
+        cmakeFlags = [
+          (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
+          (lib.cmakeFeature "CMAKE_DISABLE_FIND_PACKAGE_Z3" "On")
+        ];
+      });
 
   sha1 = stdenv.mkDerivation {
     pname = "isabelle-sha1";
