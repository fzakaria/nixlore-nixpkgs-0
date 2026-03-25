From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ansible-pylibssh: migrate to finalAttrs
Date: Wed, 25 Mar 2026 13:16:26 +0000
Message-ID: <503368.patch.e46d436564ab@nixpkgs.nixlore.dev>
In-Reply-To: <503368@nixpkgs.nixlore.dev>
References: <503368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503368/commits/e46d436564ab6acf92e55d66fc0746a76d7a1da3
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-pylibssh/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
index a16793c70f16..39c1601b0a89 100644
--- a/pkgs/development/python-modules/ansible-pylibssh/default.nix
+++ b/pkgs/development/python-modules/ansible-pylibssh/default.nix
@@ -11,13 +11,13 @@
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ansible-pylibssh";
   version = "1.3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-JD6hsJYrC2secXrA5p2sljbmHsZbNyYMMXsjYMbjDKc=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to client functionality of libssh specific to Ansible use case";
     homepage = "https://github.com/ansible/pylibssh";
-    changelog = "https://github.com/ansible/pylibssh/releases/tag/v${version}";
+    changelog = "https://github.com/ansible/pylibssh/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ wfdewith ];
   };
-}
+})
