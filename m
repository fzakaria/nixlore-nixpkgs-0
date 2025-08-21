From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xee: remove build.rs git workaround
Date: Thu, 21 Aug 2025 15:14:53 +0000
Message-ID: <435592.patch.d45f0927dee1@nixpkgs.nixlore.dev>
In-Reply-To: <435592@nixpkgs.nixlore.dev>
References: <435592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435592/commits/d45f0927dee1f27a3b5f11893eb3c2d2f1f1d85c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xee/package.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/by-name/xe/xee/package.nix b/pkgs/by-name/xe/xee/package.nix
index 932546c2c8f0..e8d4eca6fc60 100644
--- a/pkgs/by-name/xe/xee/package.nix
+++ b/pkgs/by-name/xe/xee/package.nix
@@ -24,25 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "xee"
   ];
 
-  nativeBuildInputs = [
-    # "${cargoDeps}/build-data-0.2.1/src/lib.rs" is pretty terrible
-    (writers.writePython3Bin "git" { } ''
-      import sys
-      import os
-      sys.argv[0] = os.path.basename(sys.argv[0])
-      if sys.argv == ["git", "rev-parse", "HEAD"]:
-          print("${finalAttrs.src.rev}")
-      elif sys.argv == ["git", "rev-parse", "--abbrev-ref=loose", "HEAD"]:
-          print("${finalAttrs.src.rev}")
-      elif sys.argv == ["git", "status", "-s"]:
-          pass
-      elif sys.argv == ["git", "log", "-1", "--pretty=%ct"]:
-          print(os.environ.get("SOURCE_DATE_EPOCH", "0"))
-      else:
-          raise RuntimeError(sys.argv[1:])
-    '')
-  ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
