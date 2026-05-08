From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 15:51:24 +0000
Message-ID: <517800.rc3209783702@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3209783702
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -138,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # before `fetchPnpmDeps` to ensure that the build doesn’t cache the
>      # unlicensed emoji files.

This comment needs updating a bit.
```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index e4c02f1b512d..77dd9d9aba57 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -115,9 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./force-90-days-expiration.patch
   ]
   ++ lib.optional (!withAppleEmojis) (
-    # Signal ships the Apple emoji set without a licence via an npm
-    # package and upstream does not seem terribly interested in fixing
-    # this; see:
+    # Signal ships the Apple emoji set without a licence and upstream
+    # does not seem terribly interested in fixing this; see:
     #
     # * <https://github.com/signalapp/Signal-Android/issues/5862>
     # * <https://whispersystems.discoursehosting.net/t/signal-is-likely-violating-apple-license-terms-by-using-apple-emoji-in-the-sticker-creator-and-android-and-desktop-apps/52883>
@@ -125,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     # We work around this by replacing it with the Noto Color Emoji
     # set, which is available under a FOSS licence and more likely to
     # be used on a NixOS machine anyway. The Apple emoji are removed
-    # before `fetchPnpmDeps` to ensure that the build doesn’t cache the
+    # in `postFetch` to ensure that the build doesn’t cache the
     # unlicensed emoji files.
     replaceVars ./replace-apple-emoji-with-noto-emoji.patch {
       inherit noto-fonts-color-emoji;
```
