From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 20:09:08 +0000
Message-ID: <439258.rc2361023698@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359659161@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359659161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2361023698
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +  # This is extremely bogus and should be investigated.
> +  dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
> +
> +  # On Linux, use patchelf to modify the executables so that they can
> +  # find editline/gmp.
> +  postFixup =
> +    lib.optionalString (stdenv.hostPlatform.isLinux && !(binDistUsed.isStatic or false))
> +      # Keep rpath as small as possible for patchelf#244.  All Elfs

With `autoPatchelfHook` added, `binDistUsed.archSpecificLibraries` `map`ped into `buildInputs`, and the following `postFixup` code:

```sh
# autoPatchelfHook's automatic patching seemingly runs after postFixup, but we need it patched now to run one of the binaries
autoPatchelf $out/lib/ghc
package_db=("$out"/lib/ghc*/lib/package.conf.d)
"$out/bin/ghc-pkg" --package-db="$package_db" recache
```

… I get successful patching, but a segfault when trying to run the patched binary:

```
/nix/store/30hwk04jpwn966ycq655mj39yvk3vqjl-stdenv-linux/setup: line 261:  4306 Segmentation fault         "$out/bin/ghc-pkg" --package-db="$package_db" recache
```

And when moving the `autoPatchelf` stuff until the very end of the build, the final patched files seem borked:

```
Starting program: /nix/store/09skrmz3j2hbkj64vkhlj5l66471csiy-ghc-binary-9.6.6/lib/ghc/bin/ghc-9.6.6 -B/nix/store/09skrmz3j2hbkj64vkhlj5l66471csiy-ghc-binary-9.6.6/lib/ghc/lib --help

Program received signal SIGSEGV, Segmentation fault.
0x00003ffff7fdc848 in index () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
(gdb) bt
#0  0x00003ffff7fdc848 in index () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#1  0x00003ffff7fa76c8 in ._dl_dst_count () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#2  0x00003ffff7fa3408 in ._dl_map_object_deps () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#3  0x00003ffff7fd40c8 in dl_main () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#4  0x00003ffff7fcf830 in ._dl_sysdep_start () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#5  0x00003ffff7fd1310 in ._dl_start_final () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#6  0x00003ffff7fd1a60 in ._dl_start () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
#7  0x00003ffff7fd0410 in ._start () from /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/ld64.so.1
```

So maybe https://github.com/NixOS/patchelf/issues/244 is the wrong reference (I didn't add it, again just copied from the LoongArch64 commit), but the end result are still borked binaries. Here's the build log, with the `--debug` flag added to the automatic `patchelf` calls. Maybe someone more familiar with this than me (that is, ELF and patchelf) can see something devastatingly wrong going on there.

[ghc-binary-9.6.6.patchelf.broken.log](https://github.com/user-attachments/files/22414159/ghc-binary-9.6.6.patchelf.broken.log)
