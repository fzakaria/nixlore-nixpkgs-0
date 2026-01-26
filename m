From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winetricks: 20250102 -> 20260125
Date: Mon, 26 Jan 2026 22:33:55 +0000
Message-ID: <484159.c3802075990@nixpkgs.nixlore.dev>
In-Reply-To: <484159@nixpkgs.nixlore.dev>
References: <484159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484159#issuecomment-3802075990
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: We cannot because the unrar package is an unfree package.

~~Looks like `unrar` package is missing and required to install dxwnd package.~~

~~Maybe we should consider adding this package as runtime dependency:~~

```patch
diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 76e9ee4b621f..3ffaebf6c0d9 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -16,6 +16,7 @@
   gawk,
   gnutar,
   gzip,
+  unrar,
 }:
 
 stdenv.mkDerivation rec {
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     gawk
     gnutar
     gzip
+    unrar
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
```

~~What do you think?~~
