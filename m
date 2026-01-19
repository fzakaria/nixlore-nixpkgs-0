From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.badsecrets: relax django
Date: Mon, 19 Jan 2026 20:22:58 +0000
Message-ID: <481744.patch.93bbee7df9b0@nixpkgs.nixlore.dev>
In-Reply-To: <481744@nixpkgs.nixlore.dev>
References: <481744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481744/commits/93bbee7df9b088259bf71f525e773e373472958b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badsecrets/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/badsecrets/default.nix b/pkgs/development/python-modules/badsecrets/default.nix
index e7c4c48115fa..b208c0376c1c 100644
--- a/pkgs/development/python-modules/badsecrets/default.nix
+++ b/pkgs/development/python-modules/badsecrets/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-Yvd9AGbVDOfXep8y+XzwYP2EpTvy+rwyz5hRIe7v4oc=";
   };
 
+  pythonRelaxDeps = [
+    "django"
+    "viewstate"
+  ];
+
   build-system = [
     poetry-core
     poetry-dynamic-versioning
@@ -40,8 +45,6 @@ buildPythonPackage rec {
     viewstate
   ];
 
-  pythonRelaxDeps = [ "viewstate" ];
-
   pythonImportsCheck = [ "badsecrets" ];
 
   meta = {
