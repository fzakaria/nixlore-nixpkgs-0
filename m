From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: processing: 3D sketch can no longer run on x86_64-linux
Date: Sat, 21 Mar 2026 17:52:24 +0000
Message-ID: <501949.c4103821847@nixpkgs.nixlore.dev>
In-Reply-To: <501949@nixpkgs.nixlore.dev>
References: <501949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501949#issuecomment-4103821847
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh curious. My patch is similar to yours and I just tested it on top of e1daa46f0be (without any of my other pending patches). Only difference is that this is on aarch64, but that seems unlikely to be the distinguishing factor here.
```patch

commit 6f6aeba05a09cfaa54632978510529adbaf1c944 (HEAD -> processing-xxf86vm)
Author: Tony Wasserka <neobrain@users.noreply.github.com>
Date:   Sat Mar 21 18:39:08 2026 +0100

    Add libXxf86vm as a dynamically loaded runtime dependency

diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 8c46e511ba13..0c9d2fd99cc3 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -13,6 +13,7 @@
   stripJavaArchivesHook,
   wrapGAppsHook3,
   libGL,
+  libXxf86vm,
 }:
 let
   # Force use of JDK 17, see https://github.com/processing/processing4/issues/1043
@@ -170,7 +171,7 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/unwrapped/Processing $out/bin/Processing \
       ''${gappsWrapperArgs[@]} \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libXxf86vm ]}" \
       --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
 
     runHook postInstall
```
