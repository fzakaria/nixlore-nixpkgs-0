From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rcu: Fix passthru.tests.version check
Date: Sun, 19 Apr 2026 10:41:16 +0000
Message-ID: <511358.patch.7a4533f7fbd1@nixpkgs.nixlore.dev>
In-Reply-To: <511358@nixpkgs.nixlore.dev>
References: <511358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511358/commits/7a4533f7fbd1f2b098230b454712c24c1f0de223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d904f09652f0f7c884bcd12da5d6b5e7d6dfa49a)
---
 pkgs/by-name/rc/rcu/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 0a0c4dad6c3c..b00b4130bce9 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -175,13 +175,6 @@ python3Packages.buildPythonApplication rec {
   passthru = {
     tests.version = testers.testVersion {
       package = rcu;
-      version =
-        let
-          versionSuffixPos = (lib.strings.stringLength rcu.version) - 1;
-        in
-        "d${lib.strings.substring 0 versionSuffixPos rcu.version}(${
-          lib.strings.substring versionSuffixPos 1 rcu.version
-        })";
     };
 
     # Python stuff automatically adds an updateScript that just fails
