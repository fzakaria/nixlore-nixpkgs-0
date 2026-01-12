From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wifi: remove superfluous disabled
Date: Mon, 12 Jan 2026 14:33:45 +0000
Message-ID: <479373.patch.7f005c7e49f6@nixpkgs.nixlore.dev>
In-Reply-To: <479373@nixpkgs.nixlore.dev>
References: <479373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479373/commits/7f005c7e49f6d1f5b4873df5cc3c1e3d1489da0d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wifi/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/wifi/default.nix b/pkgs/development/python-modules/wifi/default.nix
index bfbe0da09735..cb9a063b62c1 100644
--- a/pkgs/development/python-modules/wifi/default.nix
+++ b/pkgs/development/python-modules/wifi/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pbkdf2,
   pytestCheckHook,
-  pythonOlder,
   wirelesstools,
 }:
 
@@ -20,8 +19,6 @@ buildPythonPackage rec {
     hash = "sha256-scg/DvApvyQZtzDgkHFJzf9gCRfJgBvZ64CG/c2Cx8E=";
   };
 
-  disabled = pythonOlder "2.6";
-
   postPatch = ''
     substituteInPlace wifi/scan.py \
       --replace "/sbin/iwlist" "${wirelesstools}/bin/iwlist"
