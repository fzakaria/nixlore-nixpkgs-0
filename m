From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannoteai-sdk: 0.3.0 -> 0.4.0
Date: Thu, 15 Jan 2026 02:58:48 +0000
Message-ID: <480240.patch.3a82d39a340a@nixpkgs.nixlore.dev>
In-Reply-To: <480240@nixpkgs.nixlore.dev>
References: <480240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480240/commits/3a82d39a340a4df3cb0e1f52b938679c91d167e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyannoteai-sdk/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyannoteai-sdk/default.nix b/pkgs/development/python-modules/pyannoteai-sdk/default.nix
index 129e5c212f76..d2834b6a1fc2 100644
--- a/pkgs/development/python-modules/pyannoteai-sdk/default.nix
+++ b/pkgs/development/python-modules/pyannoteai-sdk/default.nix
@@ -11,15 +11,15 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyannoteai-sdk";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyannoteai_sdk";
-    inherit version;
-    hash = "sha256-QOA1ABzi3rNR/aDFNXxZhNzBrYL+JEexpi1fTOZYCa0=";
+    inherit (finalAttrs) version;
+    hash = "sha256-+9reButUNHN0rPEGmLjJwLzbWS+DOckMWhb6RB6oz50=";
   };
 
   build-system = [
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
