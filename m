From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/69] python3Packages.protoletariat: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:22 +0000
Message-ID: <476981.patch.fa51d451bb44@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/fa51d451bb44acd9fe35c046c13917a559f1e60f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protoletariat/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/protoletariat/default.nix b/pkgs/development/python-modules/protoletariat/default.nix
index 721f90d3c927..034dc8a0784f 100644
--- a/pkgs/development/python-modules/protoletariat/default.nix
+++ b/pkgs/development/python-modules/protoletariat/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "protoletariat";
   version = "3.3.10";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cpcloud";
     repo = "protoletariat";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-oaZmgen/7WkX+nNuphrcyniL7Z/OaeqlcnbCnqR5h0w=";
   };
 
@@ -52,8 +52,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python protocol buffers for the rest of us";
-    changelog = "https://github.com/cpcloud/protoletariat/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/cpcloud/protoletariat/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [ asl20 ];
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
