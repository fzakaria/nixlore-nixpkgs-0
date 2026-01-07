From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/57] python3Packages.youtubeaio: fix tests
Date: Wed, 07 Jan 2026 18:10:51 +0000
Message-ID: <477824.patch.87eeddc6e366@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/87eeddc6e366241459e35da5f18bc0d928154bd3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/youtubeaio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/youtubeaio/default.nix b/pkgs/development/python-modules/youtubeaio/default.nix
index be397e8385e7..b97727cc91e3 100644
--- a/pkgs/development/python-modules/youtubeaio/default.nix
+++ b/pkgs/development/python-modules/youtubeaio/default.nix
@@ -25,11 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-2PqVFZ5816g8Ilc0Mhlm+Gzw/eOSaC1JYPY/t2yzxCU=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/__snapshots__/test_video.ambr \
-      --replace-fail "TzInfo(0)" "TzInfo(UTC)"
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
