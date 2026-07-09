From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/42] rPackages.clustermq: fix dependencies
Date: Thu, 09 Jul 2026 14:49:39 +0000
Message-ID: <540016.patch.5c15e0a2904e@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/5c15e0a2904e740140224d84c71c8f7433ba80cb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fe157e64f922..1b38bb1a25c7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -843,7 +843,7 @@ let
       pkg-config
     ];
     httpuv = [ pkgs.zlib.dev ];
-    clustermq = [ pkgs.zeromq ];
+    clustermq = [ pkgs.pkg-config ];
     SAVE = with pkgs; [
       zlib
       bzip2
@@ -1155,7 +1155,7 @@ let
     pqsfinder = [ pkgs.boost ];
     bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
     bayesWatch = [ pkgs.boost.dev ];
-    clustermq = [ pkgs.pkg-config ];
+    clustermq = [ pkgs.zeromq ];
     coga = [ pkgs.gsl.dev ];
     mBvs = [ pkgs.gsl.dev ];
     milorGWAS = [ pkgs.zlib.dev ];
