From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] far2l: Enable GitGutter
Date: Sun, 28 Jun 2026 19:44:14 +0000
Message-ID: <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
In-Reply-To: <536419@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419/commits/ba75a043c26df7807c2ccea719cda284035aac09
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin was merged in latest far2l build.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fa/far2l/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 493d65f82e11..353d94a67104 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -58,6 +58,8 @@
   withMTP ? true,
   libmtp,
   libusb1,
+  withGitGutter ? true,
+  git,
   withArclite ? true, # Archive support with custom 7z plugin
   _7zz, # 7zip plugin (only used if withArclite is true)
   withAlign ? true, # Align plugin
@@ -149,6 +151,8 @@ stdenv.mkDerivation rec {
     ]
     # ADB plugin
     ++ lib.optional withADB android-tools
+    #  GitGutter plugin
+    ++ lib.optional withGitGutter git
     #  MTP plugin
     ++ lib.optionals withMTP [
       libmtp
@@ -194,6 +198,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "IMAGEVIEWER" withImageViewer)
     (lib.cmakeBool "ADB" withADB)
     (lib.cmakeBool "MTP" withMTP)
+    (lib.cmakeBool "GITGUTTER" withGitGutter)
     (lib.cmakeBool "PYTHON" withPython)
     (lib.cmakeBool "ARCLITE" withArclite)
 
@@ -219,6 +224,8 @@ stdenv.mkDerivation rec {
     bzip2
     gnutar
   ]
+  # Git for GitGutter plugin
+  ++ lib.optional withGitGutter git
   # Tools for ADB plugin
   ++ lib.optional withADB android-tools;
 
