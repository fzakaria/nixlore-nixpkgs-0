From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.drf-spectacular: ignore failing test with django-oauth-toolkit 3.4.1
Date: Fri, 21 Aug 2026 15:34:08 +0000
Message-ID: <555105.patch.265709ad600c@nixpkgs.nixlore.dev>
In-Reply-To: <555105@nixpkgs.nixlore.dev>
References: <555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555105/commits/265709ad600c7a16cd7de5e0f77692e74f4c52da
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-spectacular/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index 965013938ae3..3afbf1cc7263 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -75,6 +75,8 @@ buildPythonPackage rec {
   ++ django-allauth.optional-dependencies.socialaccount;
 
   disabledTestPaths = [
+    # django-oauth-toolkit 3.4.1 added a new error that the example application has
+    "tests/test_command.py::test_command_check"
     # django-rest-knox is not packaged
     "tests/contrib/test_knox_auth_token.py"
     # Outdated test artifact
