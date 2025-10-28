From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: fix md5hash and dbus
Date: Tue, 28 Oct 2025 05:32:39 +0000
Message-ID: <456204.c3454655088@nixpkgs.nixlore.dev>
In-Reply-To: <456204@nixpkgs.nixlore.dev>
References: <456204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456204#issuecomment-3454655088
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me

```diff
diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index 3afd9e4b33bf..daffc89d643b 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation {
 
   buildInputs = [
     alsa-lib
-    dbus
     libjpeg
     libtool
     libxkbcommon
@@ -98,6 +97,7 @@ stdenv.mkDerivation {
   runtimeDependencies = map lib.getLib [
     cups
     pango
+    dbus
   ];
 
   unpackPhase = ''

```
