From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] ansible-navigator: modernize
Date: Tue, 13 Jan 2026 13:29:41 +0000
Message-ID: <479685.patch.4b5196a308c5@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/4b5196a308c5886494481dce73b3bd8fc9bf6b2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index 27a12241227e..bf69dc2a68a9 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -5,15 +5,14 @@
   fetchPypi,
   ansible-lint,
 }:
-python3Packages.buildPythonApplication rec {
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-navigator";
   version = "25.12.0";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.10";
-
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "ansible_navigator";
     hash = "sha256-i6yw282NWUaCZBtAYi3rQsLk+GGyp8QHyqBi7nwwIlo=";
   };
@@ -43,8 +42,8 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Text-based user interface (TUI) for Ansible";
     homepage = "https://ansible.readthedocs.io/projects/navigator/";
-    changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${version}";
+    changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ melkor333 ];
   };
-}
+})
