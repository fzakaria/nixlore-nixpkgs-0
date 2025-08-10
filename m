From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.devpi-ldap: limit Python support
Date: Sun, 10 Aug 2025 08:48:34 +0000
Message-ID: <432462.patch.1965ee3e39c1@nixpkgs.nixlore.dev>
In-Reply-To: <432462@nixpkgs.nixlore.dev>
References: <432462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432462/commits/1965ee3e39c15d6ccc3207afe7ee8c86545623f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devpi-ldap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index 894819670e38..5a6173b2263e 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   version = "2.1.1-unstable-2023-11-28";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.13";
 
   src = fetchFromGitHub {
     owner = "devpi";
@@ -48,10 +48,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "devpi_ldap" ];
 
   meta = {
-    homepage = "https://github.com/devpi/devpi-ldap";
     description = "LDAP authentication for devpi-server";
+    homepage = "https://github.com/devpi/devpi-ldap";
     changelog = "https://github.com/devpi/devpi-ldap/blob/main/CHANGELOG.rst";
-    license = lib.licenses.mit; # according to its setup.py
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ confus ];
   };
 }
