From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.snowflake-core: migrate to finalAttrs
Date: Mon, 30 Nov 2026 23:09:16 +0000
Message-ID: <595841.patch.92fd3698ebde@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/92fd3698ebde0fe3a58c2fbcccf458c756906770
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snowflake-core/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
index 926a6d598de1..25883b337e01 100644
--- a/pkgs/development/python-modules/snowflake-core/default.nix
+++ b/pkgs/development/python-modules/snowflake-core/default.nix
@@ -11,14 +11,15 @@
   hatchling,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "snowflake-core";
   version = "1.15.0";
   pyproject = true;
 
+  # Legacy package, not available on github, and is used by snowflake-core
   src = fetchPypi {
     pname = "snowflake_core";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-0YGCOnhyfuexSWRhcS+fDD9kNluVr1SOmBBPIKF9lpg=";
   };
 
@@ -53,4 +54,4 @@ buildPythonPackage rec {
       vtimofeenko
     ];
   };
-}
+})
