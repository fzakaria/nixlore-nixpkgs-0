From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] rPackages.rtracklayer: fix dependencies
Date: Fri, 10 Jul 2026 20:13:08 +0000
Message-ID: <540492.patch.6939bb5636f5@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/6939bb5636f50db7bafa2c8e53314e346763c8d6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0cd42a005da..c4aeb057fc22 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -912,10 +912,7 @@ let
       cmake
       pkg-config
     ];
-    rtracklayer = with pkgs; [
-      zlib.dev
-      curl.dev
-    ];
+    rtracklayer = [ pkgs.pkg-config ];
     runjags = [ pkgs.jags ];
     rvg = [ pkgs.libpng.dev ];
     rzmq = [ pkgs.pkg-config ];
@@ -1516,6 +1513,10 @@ let
     ];
     rtk = [ pkgs.zlib.dev ];
     rtmpt = [ pkgs.gsl ];
+    rtracklayer = with pkgs; [
+      zlib
+      curl
+    ];
     rzmq = [ pkgs.zeromq ];
     s2 = with pkgs; [
       abseil-cpp
