From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Mon, 10 Aug 2026 20:28:51 +0000
Message-ID: <542537.c5245596477@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5245596477
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny I needed this patch to get the quake3 packages to build reliably

```patch
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 72d166aa23a1..38e5efe1874f 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -66,13 +66,17 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     install -Dm644 ${finalAttrs.src}/misc/quake3.svg \
       $out/share/icons/hicolor/scalable/apps/ioquake3.svg
-
     makeWrapper $out/share/ioquake3/ioq3ded $out/bin/ioq3ded
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapper $out/share/ioquake3/ioquake3 $out/bin/ioquake3
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
     mv $out/share/ioquake3/ioquake3.app $out/Applications/
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/ioquake3.app/Contents/MacOS/ioquake3 $out/bin/ioquake3
+    makeWrapper $out/share/ioquake3/ioq3ded $out/Applications/ioquake3.app/Contents/MacOS/ioq3ded
   '';
 
   desktopItems = [
```

I'm a bit hesitant to merge that here, as the wrapper-creating logic in the quake3 package might be wrong given the new application layout and we maybe should update that instead. At least this seems to work now though.
