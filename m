From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libdvdnav: specify and test meta.pkgConfigModules
Date: Tue, 20 Oct 2026 00:52:50 +0000
Message-ID: <576174.patch.0c3126845d02@nixpkgs.nixlore.dev>
In-Reply-To: <576174@nixpkgs.nixlore.dev>
References: <576174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576174/commits/0c3126845d021fe1343af941447d0f1ff9b5fa05
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdnav/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index b407d8b61131..9be7f2b94670 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  testers,
   fetchFromGitLab,
   gitUpdater,
 
@@ -35,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit libdvdread;
 
     updateScript = gitUpdater { };
+
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = {
@@ -43,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.wmertens ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "dvdnav" ];
   };
 })
