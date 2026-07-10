From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.signalslot: migrate to pyproject
Date: Fri, 10 Jul 2026 07:58:47 +0000
Message-ID: <540238.patch.b057d51894dc@nixpkgs.nixlore.dev>
In-Reply-To: <540238@nixpkgs.nixlore.dev>
References: <540238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540238/commits/b057d51894dc5df108d5b0c57a6a120d6fa9784f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signalslot/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signalslot/default.nix b/pkgs/development/python-modules/signalslot/default.nix
index a7e12c9c0a32..d6a4afad0966 100644
--- a/pkgs/development/python-modules/signalslot/default.nix
+++ b/pkgs/development/python-modules/signalslot/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   contexter,
   eventlet,
   mock,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "signalslot";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -26,7 +27,9 @@ buildPythonPackage rec {
       --replace "--cov-report html" ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     contexter
     six
   ];
