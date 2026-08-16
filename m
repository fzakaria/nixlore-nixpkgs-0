From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.niworkflows: cleanup
Date: Sun, 16 Aug 2026 20:05:55 +0000
Message-ID: <553423.patch.cc27f5d6905c@nixpkgs.nixlore.dev>
In-Reply-To: <553423@nixpkgs.nixlore.dev>
References: <553423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553423/commits/cc27f5d6905c5bb2aced10e50bcc3c168a68e783
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niworkflows/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niworkflows/default.nix b/pkgs/development/python-modules/niworkflows/default.nix
index 102570ee3581..c71ba305df0a 100644
--- a/pkgs/development/python-modules/niworkflows/default.nix
+++ b/pkgs/development/python-modules/niworkflows/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage (finalAttrs: {
   pname = "niworkflows";
   version = "1.14.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nipreps";
@@ -55,13 +56,14 @@ buildPythonPackage (finalAttrs: {
   # fails to determine the version automatically
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
-  pythonRelaxDeps = [ "traits" ];
-
   build-system = [
     hatch-vcs
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "traits"
+  ];
   dependencies = [
     acres
     attrs
