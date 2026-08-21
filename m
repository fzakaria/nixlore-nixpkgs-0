From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: temurin-bin-25: jlink does not function - SHA-512 sum check failed
Date: Fri, 21 Aug 2026 15:52:01 +0000
Message-ID: <554925.c5372152820@nixpkgs.nixlore.dev>
In-Reply-To: <554925@nixpkgs.nixlore.dev>
References: <554925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554925#issuecomment-5372152820
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer jlink versions check the hash of files it includes in the image.

This particular issue occurs because stdenv moves the manpages to `$out/share/man` (jlink looks in `$out/man`) and compresses them. But if we fix that (see below), we just get a different error: `/nix/store/2v0h8zx80722igz3npzk4bd997vffc07-temurin-bin-25.0.3/bin/java has been modified`. Which is true, since we replace the binary with a wrapper. I did some research but could not find a way to disable the integrity checks.. so I'm not sure how to fix the issue.

```diff
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 8fe6a9f59b3a..7dee6e87f44a 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -84,6 +84,8 @@ let
     # See: https://github.com/NixOS/patchelf/issues/10
     dontStrip = 1;
 
+    dontGzipMan = 1;
+
     installPhase = ''
       cd ..
 
@@ -127,6 +129,10 @@ let
         patchelf --add-needed libfontconfig.so {} \;
     '';
 
+    postFixup = ''
+      ln -s $out/share/man $out/man
+    '';
+
     # FIXME: use multiple outputs or return actual JRE package
     passthru = {
       jre = result;

```
