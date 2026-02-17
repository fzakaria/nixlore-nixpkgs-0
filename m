From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Tue, 17 Feb 2026 20:11:08 +0000
Message-ID: <491101.c3916849846@nixpkgs.nixlore.dev>
In-Reply-To: <491101@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#issuecomment-3916849846
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, some more findings: this works for the main functionality, but seems to leave update-drive-db broken, even after adding xterm.

My (slightly better? maybe?) solution looks like this:

```diff
diff --git a/pkgs/by-name/gs/gsmartcontrol/package.nix b/pkgs/by-name/gs/gsmartcontrol/package.nix
index 27bff9bb23b3..cf9f59659ad1 100644
--- a/pkgs/by-name/gs/gsmartcontrol/package.nix
+++ b/pkgs/by-name/gs/gsmartcontrol/package.nix
@@ -6,8 +6,8 @@
   cmake,
   gtkmm3,
   pkg-config,
-  wrapGAppsHook3,
-  pcre-cpp,
+  xterm,
+  makeWrapper,
   adwaita-icon-theme,
 }:
 
@@ -30,21 +30,24 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    wrapGAppsHook3
+    makeWrapper
   ];
 
   buildInputs = [
     gtkmm3
-    pcre-cpp
     adwaita-icon-theme
   ];
 
   enableParallelBuilding = true;
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ smartmontools ]}"
-    )
+  postFixup = ''
+    wrapProgram $out/bin/gsmartcontrol \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          smartmontools
+          xterm # For `update-smart-drivedb`
+        ]
+      }
   '';
``` 
but trying to run the db function shows that it can't find smartmontools (but that seems to be the case for your solution as well, I think?)

I think either way it's probably best to merge something, so that base function is there, and then report upstream to see if we can get a proper solution. Since I don't actually use the software, someone who does should probably be the one to report it.
