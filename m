From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] papis: ignore failing test
Date: Sun, 25 Jan 2026 14:27:48 +0000
Message-ID: <483651.patch.e83b1509d144@nixpkgs.nixlore.dev>
In-Reply-To: <483651@nixpkgs.nixlore.dev>
References: <483651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483651/commits/e83b1509d1442245ed17ea88717e0e1f95a876fc
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/papis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 111bf954bef4..2a6a1f2ee37a 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -122,6 +122,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Require network access
     "test_yaml_unicode_dump"
+    # FileNotFoundError: Command not found: 'init'
+    "test_git_cli"
   ];
 
   patches = [
