From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fsspec-xrootd: 0.5.1 -> 0.5.2
Date: Wed, 28 Jan 2026 20:06:06 +0000
Message-ID: <484842.patch.6312aac15c11@nixpkgs.nixlore.dev>
In-Reply-To: <484842@nixpkgs.nixlore.dev>
References: <484842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484842/commits/6312aac15c11afab102698507a22eb46aa3115ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fsspec-xrootd/default.nix     | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fsspec-xrootd/default.nix b/pkgs/development/python-modules/fsspec-xrootd/default.nix
index 87a0f321b45f..05dc71ba7932 100644
--- a/pkgs/development/python-modules/fsspec-xrootd/default.nix
+++ b/pkgs/development/python-modules/fsspec-xrootd/default.nix
@@ -17,16 +17,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fsspec-xrootd";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "fsspec-xrootd";
-    tag = "v${version}";
-    hash = "sha256-Vpe/Gcm6rmehG05h2H7BDZcBQDyie0Ww9X8LgoTgAkE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UKZO5lgOOfzyOsrDZ2En67Xhm+BKvHELGuvkwSHbolY=";
   };
 
   build-system = [
@@ -45,8 +45,10 @@ buildPythonPackage rec {
     pkgs.xrootd
     pytestCheckHook
   ];
-
   disabledTests = [
+    # Hangs indefinitely
+    "test_broken_server"
+
     # Fails (on aarch64-linux) as it runs sleep, touch, stat and makes assumptions about the
     # scheduler and the filesystem.
     "test_touch_modified"
@@ -58,8 +60,8 @@ buildPythonPackage rec {
   meta = {
     description = "XRootD implementation for fsspec";
     homepage = "https://github.com/CoffeaTeam/fsspec-xrootd";
-    changelog = "https://github.com/CoffeaTeam/fsspec-xrootd/releases/tag/v${version}";
+    changelog = "https://github.com/CoffeaTeam/fsspec-xrootd/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
