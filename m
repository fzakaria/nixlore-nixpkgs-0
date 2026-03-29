From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: finamp: add aarch64 support
Date: Sun, 29 Mar 2026 18:20:36 +0000
Message-ID: <503742.c4150778639@nixpkgs.nixlore.dev>
In-Reply-To: <503742@nixpkgs.nixlore.dev>
References: <503742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503742#issuecomment-4150778639
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't have an aarch64 machine. But a friend of mine was able to test it. The patch doesn't work on 0.9.22-beta, but rebased on top of #502336 it works.

The rebased patch:
```diff
diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index 4e2a80b5b1..87e714b8fe 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -5,6 +5,7 @@
   mpv-unwrapped,
   patchelf,
   fetchFromGitHub,
+  fetchurl,
   copyDesktopItems,
   makeDesktopItem,
   runCommand,
@@ -16,6 +17,10 @@
 }:
 let
   version = "0.9.23-beta";
+  aarchRelease = fetchurl {
+    url = "https://github.com/UnicornsOnLSD/finamp/releases/download/${version}/finamp-${version}-linux-arm64.tar.gz";
+    hash = "sha256-XQJiR2WIIp08wXSxbFtXxPN1xKEXrr/CTOmcadFiBAQ=";
+  };
 in
 flutter341.buildFlutterApplication {
   inherit version;
@@ -38,6 +43,9 @@
   buildInputs = [ mpv-unwrapped ];
 
   postFixup = ''
+    tmp=$(mktemp -d)
+    tar -xf ${aarchRelease} -C $tmp
+    cp $tmp/bundle/lib/libisar.so $out/app/finamp/lib/
     patchelf $out/app/$pname/finamp --add-needed libisar.so --add-needed libmpv.so --add-needed libflutter_discord_rpc.so --add-rpath ${
       lib.makeLibraryPath [ mpv-unwrapped ]
     }
@@ -98,8 +106,6 @@
   };
 
   meta = {
-    # Finamp depends on `Ã¬sar`, which for Linux is only compiled for x86_64. https://github.com/UnicornsOnLSD/finamp/issues/766
-    broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64;
     description = "Open source Jellyfin music player";
     homepage = "https://github.com/UnicornsOnLSD/finamp";
     license = lib.licenses.mpl20;
```
