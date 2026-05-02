From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioblescan: use finalAttrs
Date: Sat, 02 May 2026 00:24:01 +0000
Message-ID: <515677.patch.1b10d4d7b5c3@nixpkgs.nixlore.dev>
In-Reply-To: <515677@nixpkgs.nixlore.dev>
References: <515677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515677/commits/1b10d4d7b5c3ab781acef4122e00fa3296fc0a7a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioblescan/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioblescan/default.nix b/pkgs/development/python-modules/aioblescan/default.nix
index 78abc237d2ae..d53bfe7a9e65 100644
--- a/pkgs/development/python-modules/aioblescan/default.nix
+++ b/pkgs/development/python-modules/aioblescan/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioblescan";
   version = "0.2.14";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "frawau";
     repo = "aioblescan";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JeA9jX566OSRiejdnlifbcNGm0J0C+xzA6zXDUyZ6jc=";
   };
 
@@ -28,8 +28,8 @@ buildPythonPackage rec {
     description = "Library to listen for BLE advertized packets";
     mainProgram = "aioblescan";
     homepage = "https://github.com/frawau/aioblescan";
-    changelog = "https://github.com/frawau/aioblescan/releases/tag/${version}";
+    changelog = "https://github.com/frawau/aioblescan/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
