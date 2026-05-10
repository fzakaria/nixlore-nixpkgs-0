From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.gitpython: modernize
Date: Sun, 10 May 2026 21:45:48 +0000
Message-ID: <518862.patch.a31d53a90c3b@nixpkgs.nixlore.dev>
In-Reply-To: <518862@nixpkgs.nixlore.dev>
References: <518862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518862/commits/a31d53a90c3b77ddb171265cac7f62f347907611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8e5a6dec539ac9b83e9ceaa5c07554c2cabf252)
---
 .../python-modules/gitpython/default.nix      | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index 50e762e24ca0..b3b9a81a027e 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -5,16 +5,13 @@
   fetchFromGitHub,
   gitdb,
   pkgs,
-  pythonOlder,
-  typing-extensions,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "gitpython";
   version = "3.1.45";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitpython-developers";
@@ -23,18 +20,19 @@ buildPythonPackage rec {
     hash = "sha256-VHnuHliZEc/jiSo/Zi9J/ipAykj7D6NttuzPZiE8svM=";
   };
 
-  propagatedBuildInputs = [
-    ddt
-    gitdb
-    pkgs.gitMinimal
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
-
   postPatch = ''
     substituteInPlace git/cmd.py \
       --replace 'git_exec_name = "git"' 'git_exec_name = "${pkgs.gitMinimal}/bin/git"'
   '';
 
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ddt
+    gitdb
+    pkgs.gitMinimal
+  ];
+
   # Tests require a git repo
   doCheck = false;
 
