From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] shadps4{,-qtlauncher}: modernize
Date: Mon, 17 Aug 2026 05:12:28 +0000
Message-ID: <553525.patch.ed63113618f1@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/ed63113618f1646dd58d50ad07e0b0e2e77efd38
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f03b66c61ad0801cf6ac55241b2ab1e9bc90afc8)
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 4 +++-
 pkgs/by-name/sh/shadps4/package.nix            | 7 ++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index 751034e4b70b..ffce5fba7fb1 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -99,13 +99,15 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     inherit (shadps4.meta)
+      homepage
+      downloadPage
+      donationPage
       platforms
       license
       maintainers
       ;
 
     description = shadps4.meta.description + " (Qt UI)";
-    homepage = "https://github.com/shadps4-emu/shadps4-qtlauncher";
     mainProgram = "shadPS4QtLauncher";
   };
 })
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 4a3df8dc495b..4111f4b3ca71 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -102,6 +102,9 @@ clangStdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # https://github.com/shadps4-emu/shadPS4/pull/4786
     (fetchpatch2 {
@@ -219,7 +222,9 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Early in development PS4 emulator";
-    homepage = "https://github.com/shadps4-emu/shadPS4";
+    homepage = "https://shadps4.net";
+    downloadPage = "https://shadps4.net/downloads";
+    donationPage = "https://ko-fi.com/shadps4";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       ryand56
