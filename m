From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.starsessions: 2.2.1 -> .2.2.0"
Date: Wed, 22 Jul 2026 23:58:22 +0000
Message-ID: <544718.patch.00d4b4e573d5@nixpkgs.nixlore.dev>
In-Reply-To: <544718@nixpkgs.nixlore.dev>
References: <544718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544718/commits/00d4b4e573d53c2b57afeba67fa21ab70d2d5ee7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9ff5dc67fa0d641351a9f44cb9d8671f5d59781f.

Since recently, additional python metadata validation was enabled,
exposing this mistake as:

packaging.version.InvalidVersion: Invalid version: '.2.2.0'
---
 pkgs/development/python-modules/starsessions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starsessions/default.nix b/pkgs/development/python-modules/starsessions/default.nix
index b18044fd19d2..9fbd1de35674 100644
--- a/pkgs/development/python-modules/starsessions/default.nix
+++ b/pkgs/development/python-modules/starsessions/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "starsessions";
-  version = ".2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alex-oleshkevich";
     repo = "starsessions";
     tag = "v${version}";
-    hash = "sha256-CR8eMyYyr+iFf2l1QE0N762LdkxemOayn/s++mBZRqA=";
+    hash = "sha256-JI044sn6LQI37PvSLdz2dooa3v5qdHmp6DZD0p7VzJU=";
   };
 
   build-system = [ poetry-core ];
