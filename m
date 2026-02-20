From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] devpi-ldap: disable for Python 3.14
Date: Fri, 20 Feb 2026 00:59:06 +0000
Message-ID: <492316.patch.58e1d5c3720d@nixpkgs.nixlore.dev>
In-Reply-To: <492316@nixpkgs.nixlore.dev>
References: <492316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492316/commits/58e1d5c3720df7db63aacddf46dc5333c92d8b9f
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devpi-ldap/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index 3112bc4fd52f..cbb78585c1da 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -9,6 +9,7 @@
   pytest-flake8,
   pytestCheckHook,
   pythonOlder,
+  pythonAtLeast,
   pyyaml,
   setuptools,
   webtest,
@@ -19,7 +20,8 @@ buildPythonPackage {
   version = "2.1.1-unstable-2023-11-28";
   pyproject = true;
 
-  disabled = pythonOlder "3.13";
+  # build-system broken for 3.14, package incompatible <3.13
+  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "devpi";
