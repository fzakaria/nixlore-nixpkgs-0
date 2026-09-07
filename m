From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpaper: enable structuredAttrs
Date: Mon, 07 Sep 2026 22:02:06 +0000
Message-ID: <561054.patch.f7bb6dd755f4@nixpkgs.nixlore.dev>
In-Reply-To: <561054@nixpkgs.nixlore.dev>
References: <561054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561054/commits/f7bb6dd755f42a5e89b287d5cef7d713f4a9d550
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpaper/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpaper/package.nix b/pkgs/by-name/li/libpaper/package.nix
index 025602807463..08be8cc12196 100644
--- a/pkgs/by-name/li/libpaper/package.nix
+++ b/pkgs/by-name/li/libpaper/package.nix
@@ -23,11 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   # as "${prefix}/etc", which is not expanded by AC_SUBST so libpaper will look
   # for config files in (literally, without expansion) '${prefix}/etc'. Manually
   # setting sysconfdir fixes this issue.
-  preConfigure = ''
-    configureFlagsArray+=(
-      "--sysconfdir=$out/etc"
-    )
-  '';
+  configureFlags = [
+    "--sysconfdir=${placeholder "out"}/etc"
+  ];
 
   # Set the default paper to letter (this is what libpaper uses as default as well,
   # if you call getdefaultpapername()).
@@ -37,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     echo letter > $out/etc/papersize
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/rrthomas/libpaper/releases/tag/v${finalAttrs.version}";
     description = "Library for handling paper characteristics";
