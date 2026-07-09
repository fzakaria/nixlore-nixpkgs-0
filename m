From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] rPackages.rzmq: fix dependencies
Date: Thu, 09 Jul 2026 14:49:40 +0000
Message-ID: <540016.patch.3e67b1997828@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/3e67b19978289d1ef116ff2552021c4a4d909270
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1b38bb1a25c7..20ade90c7a74 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -838,10 +838,7 @@ let
       zlib.dev
       boost
     ];
-    rzmq = with pkgs; [
-      zeromq
-      pkg-config
-    ];
+    rzmq = [ pkgs.pkg-config ];
     httpuv = [ pkgs.zlib.dev ];
     clustermq = [ pkgs.pkg-config ];
     SAVE = with pkgs; [
@@ -1155,6 +1152,7 @@ let
     pqsfinder = [ pkgs.boost ];
     bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
     bayesWatch = [ pkgs.boost.dev ];
+    rzmq = [ pkgs.zeromq ];
     clustermq = [ pkgs.zeromq ];
     coga = [ pkgs.gsl.dev ];
     mBvs = [ pkgs.gsl.dev ];
