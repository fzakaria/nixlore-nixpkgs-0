From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Pacakges.python-gvm: modernize
Date: Thu, 23 Oct 2025 03:44:41 +0000
Message-ID: <454763.patch.7008502ed077@nixpkgs.nixlore.dev>
In-Reply-To: <454763@nixpkgs.nixlore.dev>
References: <454763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454763/commits/7008502ed0774b3465c4f20a29fdc713e3e51f8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-gvm/default.nix           | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index 7730649d7e82..c2a5e831f105 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -9,21 +9,18 @@
   poetry-core,
   pontos,
   pytestCheckHook,
-  pythonOlder,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-gvm";
   version = "26.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "python-gvm";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9aqX6/Xb0E4+Ar95NwaCXxPTF0m9zLgzQSSacQqaPyc=";
   };
 
@@ -55,8 +52,8 @@ buildPythonPackage rec {
   meta = {
     description = "Collection of APIs that help with remote controlling a Greenbone Security Manager";
     homepage = "https://github.com/greenbone/python-gvm";
-    changelog = "https://github.com/greenbone/python-gvm/releases/tag/${src.tag}";
-    license = with lib.licenses; [ gpl3Plus ];
+    changelog = "https://github.com/greenbone/python-gvm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
