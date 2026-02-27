From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: disable slow tests
Date: Fri, 27 Feb 2026 01:31:07 +0000
Message-ID: <494547.patch.b9c75a3094f0@nixpkgs.nixlore.dev>
In-Reply-To: <494547@nixpkgs.nixlore.dev>
References: <494547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494547/commits/b9c75a3094f06c8050a4532a419c3f00e907f810
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are annoying and racy with pproxy. We're running over 5k tests, this
is fine.
---
 pkgs/development/python-modules/psycopg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 021393718212..e3e13ac78944 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -226,6 +226,7 @@ buildPythonPackage rec {
     "refcount"
     "timing"
     "flakey"
+    "slow"
   ];
 
   postCheck = ''
