From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] v4l2-relayd: use finalAttrs
Date: Sat, 30 Aug 2025 15:34:09 +0000
Message-ID: <438647.patch.912b0bff9a32@nixpkgs.nixlore.dev>
In-Reply-To: <438647@nixpkgs.nixlore.dev>
References: <438647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438647/commits/912b0bff9a32b6a23be63deaa8730f5b9f10ea40
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l2-relayd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
index b4b47eb35a16..3db282309fa8 100644
--- a/pkgs/by-name/v4/v4l2-relayd/package.nix
+++ b/pkgs/by-name/v4/v4l2-relayd/package.nix
@@ -10,13 +10,13 @@
   which,
   gitUpdater,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "v4l2-relayd";
   version = "0.1.5";
 
   src = fetchgit {
     url = "https://git.launchpad.net/v4l2-relayd";
-    tag = "upstream/${version}";
+    tag = "upstream/${finalAttrs.version}";
     hash = "sha256-D+OWkny+TYNJt08X+nl7EYs5tp51vjvig/vuID6lkmg=";
   };
 
@@ -47,4 +47,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ betaboon ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
