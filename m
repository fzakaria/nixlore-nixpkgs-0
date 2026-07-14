From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.flask-ldap3-login: fix version metadata
Date: Tue, 14 Jul 2026 15:40:01 +0000
Message-ID: <541843.patch.97913a345824@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/97913a3458242e56c69535611839e52118ce43f5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-ldap3-login/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flask-ldap3-login/default.nix b/pkgs/development/python-modules/flask-ldap3-login/default.nix
index e321014da32a..ebbf0ed81167 100644
--- a/pkgs/development/python-modules/flask-ldap3-login/default.nix
+++ b/pkgs/development/python-modules/flask-ldap3-login/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   flask,
   flask-wtf,
@@ -24,6 +25,8 @@ buildPythonPackage rec {
     hash = "sha256-bWu+hCVnNRSWvXgB2pAcCdhXJQEg3mZeAfZgxUqVOkY=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ setuptools ];
 
   dependencies = [
