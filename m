From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: finamp: add aarch64 support
Date: Fri, 27 Mar 2026 16:23:48 +0000
Message-ID: <503742.c4143754485@nixpkgs.nixlore.dev>
In-Reply-To: <503742@nixpkgs.nixlore.dev>
References: <503742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503742#issuecomment-4143754485
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DSeeLP Can you try this patch? It builds, but I don't have an aarch64 machine to test on atm, and struggling to get something setup with a gui. Obviously would need some work, but I think this may be a reasonable approach to getting the patched `libisar.so`. I had a pain building that directly, and it is already available in the `finamp` release.

```diff
diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index 61f0e26d50..dd79643295 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -5,11 +5,16 @@
   mpv-unwrapped,
   patchelf,
   fetchFromGitHub,
+  fetchurl,
   copyDesktopItems,
   makeDesktopItem,
 }:
 let
-  version = "0.9.22-beta";
+  version = "0.9.23-beta";
+  aarchRelease = fetchurl {
+    url = "https://github.com/UnicornsOnLSD/finamp/releases/download/${version}/finamp-${version}-linux-arm64.tar.gz";
+    hash = "sha256-XQJiR2WIIp08wXSxbFtXxPN1xKEXrr/CTOmcadFiBAQ=";
+  };
 in
 flutter338.buildFlutterApplication {
   inherit version;
@@ -42,6 +47,9 @@ flutter338.buildFlutterApplication {
   };
 
   postFixup = ''
+    tmp=$(mktemp -d)
+    tar -xf ${aarchRelease} -C $tmp
+    cp $tmp/bundle/lib/libisar.so $out/app/finamp/lib/
     patchelf $out/app/$pname/finamp --add-needed libisar.so --add-needed libmpv.so --add-needed libflutter_discord_rpc.so --add-rpath ${
       lib.makeLibraryPath [ mpv-unwrapped ]
     }
@@ -71,8 +79,6 @@ flutter338.buildFlutterApplication {
   ];
 
   meta = {
-    # Finamp depends on `ìsar`, which for Linux is only compiled for x86_64. https://github.com/jmshrv/finamp/issues/766
-    broken = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64;
     description = "Open source Jellyfin music player";
     homepage = "https://github.com/jmshrv/finamp";
     license = lib.licenses.mpl20;
```
