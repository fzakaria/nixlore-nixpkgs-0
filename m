From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tern: migrate to pyproject
Date: Fri, 24 Jul 2026 09:17:45 +0000
Message-ID: <545168.patch.18a7730f6dcf@nixpkgs.nixlore.dev>
In-Reply-To: <545168@nixpkgs.nixlore.dev>
References: <545168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545168/commits/18a7730f6dcf48c30561713a02b216dbda8dcf83
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tern/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tern/default.nix b/pkgs/development/python-modules/tern/default.nix
index 285d38f245a5..f5c4b38bd83a 100644
--- a/pkgs/development/python-modules/tern/default.nix
+++ b/pkgs/development/python-modules/tern/default.nix
@@ -5,6 +5,7 @@
   docker,
   dockerfile-parse,
   fetchPypi,
+  setuptools,
   gitpython,
   idna,
   license-expression,
@@ -20,20 +21,23 @@
 buildPythonPackage rec {
   pname = "tern";
   version = "2.12.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-yMIvFiliEHrbZMqvX3ZAROWcqii5VmB54QEYHGRJocA=";
   };
 
+  build-system = [
+    setuptools
+    pbr
+  ];
+
   preBuild = ''
     cp requirements.{in,txt}
   '';
 
-  nativeBuildInputs = [ pbr ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     pyyaml
     docker
     dockerfile-parse
