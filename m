From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.coq-tools: switch to finalAttrs
Date: Mon, 25 May 2026 18:49:30 +0000
Message-ID: <524141.patch.efae21db94f6@nixpkgs.nixlore.dev>
In-Reply-To: <524141@nixpkgs.nixlore.dev>
References: <524141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524141/commits/efae21db94f6d1a2194cfeb4e5e268eff554633c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afa949fd3ba98571e3a5318fce778d54eee7cf75)
---
 pkgs/development/python-modules/coq-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/coq-tools/default.nix b/pkgs/development/python-modules/coq-tools/default.nix
index 561a832b2166..cdcb8fabde97 100644
--- a/pkgs/development/python-modules/coq-tools/default.nix
+++ b/pkgs/development/python-modules/coq-tools/default.nix
@@ -6,14 +6,14 @@
   subprocess4,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "coq-tools";
   version = "0.0.42";
   pyproject = true;
 
   src = fetchPypi {
     pname = "coq_tools";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-d+SAGmZKUQo2ZKuC91r/2RHDvi5GCIKGTxcuau1kN0U=";
   };
 
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
