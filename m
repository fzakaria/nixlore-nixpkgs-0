From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] level-zero: add `meta.pkgConfigModules` and `passthru.tests.pkg-config`
Date: Thu, 12 Nov 2026 20:33:36 +0000
Message-ID: <587363.patch.84e55f2bbc20@nixpkgs.nixlore.dev>
In-Reply-To: <587363@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363/commits/84e55f2bbc2050fe0e21e3663adbc8b517bcc358
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/level-zero/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index ca167e4967bc..01b9de3729f6 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -6,6 +6,7 @@
   intel-compute-runtime,
   openvino,
   stdenv,
+  testers,
   nix-update-script,
 }:
 
@@ -39,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       inherit intel-compute-runtime openvino;
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
     updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
@@ -53,5 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
       ziguana
       recutita
     ];
+    pkgConfigModules = [
+      "level-zero"
+      "libze_loader"
+    ];
   };
 })
