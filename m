From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: init at 1.0.3
Date: Mon, 16 Mar 2026 13:01:56 +0000
Message-ID: <500286.c4067506139@nixpkgs.nixlore.dev>
In-Reply-To: <500286@nixpkgs.nixlore.dev>
References: <500286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500286#issuecomment-4067506139
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some fontconfig "errors", fix:

```diff
diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index c86b0ec7d4be..feabcd90da00 100644
--- a/pkgs/by-name/ob/ob-xf/package.nix
+++ b/pkgs/by-name/ob/ob-xf/package.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   cmake,
   pkg-config,
+  writableTmpDirAsHomeHook,
   alsa-lib,
   freetype,
   fontconfig,
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -64,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   # JUCE dlopen's x11 at runtime, crashes without it
   env.NIX_LDFLAGS = "-lX11";
 
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
   installPhase = ''
     runHook preInstall
 

```
