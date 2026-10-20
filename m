From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libdvdnav: add updateScript
Date: Tue, 20 Oct 2026 00:52:49 +0000
Message-ID: <576174.patch.a22f53ab2590@nixpkgs.nixlore.dev>
In-Reply-To: <576174@nixpkgs.nixlore.dev>
References: <576174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576174/commits/a22f53ab25902f325c5a4feb5cbc9b95a5c4e875
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdnav/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index 272e133f6d03..b407d8b61131 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  gitUpdater,
 
   pkg-config,
   meson,
@@ -30,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libdvdread ];
 
+  passthru = {
+    inherit libdvdread;
+
+    updateScript = gitUpdater { };
+  };
+
   meta = {
     homepage = "http://dvdnav.mplayerhq.hu/";
     description = "Library that implements DVD navigation features such as DVD menus";
@@ -37,6 +44,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.wmertens ];
     platforms = lib.platforms.unix;
   };
-
-  passthru = { inherit libdvdread; };
 })
