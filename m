From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bashlex: migrate to pyproject
Date: Sat, 06 Jun 2026 08:09:17 +0000
Message-ID: <528701.patch.f959b4590f16@nixpkgs.nixlore.dev>
In-Reply-To: <528701@nixpkgs.nixlore.dev>
References: <528701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528701/commits/f959b4590f1684fe3ee63ff3fc3fbe3035b98c2d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bashlex/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bashlex/default.nix b/pkgs/development/python-modules/bashlex/default.nix
index fd319178e678..7086beb3092e 100644
--- a/pkgs/development/python-modules/bashlex/default.nix
+++ b/pkgs/development/python-modules/bashlex/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
+  setuptools,
   pytestCheckHook,
 }:
 
@@ -10,7 +11,7 @@ buildPythonPackage rec {
   pname = "bashlex";
   version = "0.18";
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idank";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-ddZN91H95RiTLXx4lpES1Dmz7nNsSVUeuFuOEpJ7LQI=";
   };
 
+  build-system = [ setuptools ];
+
   # workaround https://github.com/idank/bashlex/issues/51
   preBuild = ''
     ${python.pythonOnBuildForHost.interpreter} -c 'import bashlex'
