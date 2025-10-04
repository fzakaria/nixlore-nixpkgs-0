From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvchecker: 2.18 -> 2.19
Date: Sat, 04 Oct 2025 05:22:36 +0000
Message-ID: <448446.patch.7c4f7085fad5@nixpkgs.nixlore.dev>
In-Reply-To: <448446@nixpkgs.nixlore.dev>
References: <448446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448446/commits/7c4f7085fad59f2495961879ffb1ebb91d4c6b18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
(cherry picked from commit d8500118d489361884b135fc4987cadbeea704e3)
---
 pkgs/development/python-modules/nvchecker/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index fe1461b78801..f4ae4bdd3e5a 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -19,11 +19,12 @@
   awesomeversion,
   packaging,
   lxml,
+  zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.18";
+  version = "2.19";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "lilydjwg";
     repo = "nvchecker";
     tag = "v${version}";
-    hash = "sha256-6uFox07mZeKwyhRXGuU8dMoPhLB5CkgdLaWCfG2dy4k=";
+    hash = "sha256-C8g8uhuWOl3zPCjTaGs21yJ8k3tmvZE8U9LzSXoDSxE=";
   };
 
   build-system = [ setuptools ];
@@ -77,6 +78,8 @@ buildPythonPackage rec {
     awesomeversion = [ awesomeversion ];
     pypi = [ packaging ];
     htmlparser = [ lxml ];
+    rpmrepo = [ lxml ] ++ lib.optionals (pythonOlder "3.14") [ zstandard ];
+    jq = [ jq ];
   };
 
   passthru.updateScript = nix-update-script { };
