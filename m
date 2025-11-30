From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpio-utils: Build failure
Date: Sun, 30 Nov 2025 04:49:45 +0000
Message-ID: <437404.c3592192353@nixpkgs.nixlore.dev>
In-Reply-To: <437404@nixpkgs.nixlore.dev>
References: <437404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437404#issuecomment-3592192353
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first error (`make: *** empty variable name.  Stop.`) can be fixed with this patch:

```patch
--- a/pkgs/os-specific/linux/kernel/gpio-utils.nix
+++ b/pkgs/os-specific/linux/kernel/gpio-utils.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation {
   pname = "gpio-utils";
   version = linux.version;
 
-  inherit (linux) src makeFlags;
+  inherit (linux) src;
+  makeFlags = linux.commonMakeFlags;
 
   preConfigure = ''
     cd tools/gpio
```

That fixes the build until e9b2edb4916328647571aee01b2a83c02e585df5 (https://github.com/NixOS/nixpkgs/pull/402198) where it breaks again with this error:

```
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find Scrt1.o: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [Makefile:49: lsgpio] Error 1
```
