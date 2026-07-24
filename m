From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Fri, 24 Jul 2026 11:41:40 +0000
Message-ID: <542537.c5069447738@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5069447738
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed this patch to make it build and run on darwin:

```patch
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 50236cb4792e..876923626568 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -67,12 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 ${finalAttrs.src}/misc/quake3.svg \
       $out/share/icons/hicolor/scalable/apps/ioquake3.svg
 
-    makeWrapper $out/share/ioquake3/ioquake3 $out/bin/ioquake3
     makeWrapper $out/share/ioquake3/ioq3ded $out/bin/ioq3ded
   ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+     makeWrapper $out/share/ioquake3/ioquake3 $out/bin/ioquake3
+  ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
-    mv build/release-darwin-${stdenv.hostPlatform.darwinArch}/ioquake3.app $out/Applications/
+    mv $out/share/ioquake3/ioquake3.app $out/Applications/
   '';
 
   desktopItems = [
```

I am a bit hesitant about not wrapping the application on darwin - it works without wrapping it, but I also do not have a full understanding what wrapping should do? In the past I always used it to prepend something to the path but here makeWrapper seems to be used like a kind of symlink?
