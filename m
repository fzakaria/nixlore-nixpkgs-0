From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Thu, 23 Oct 2025 16:41:51 +0000
Message-ID: <454402.rc2455989519@nixpkgs.nixlore.dev>
In-Reply-To: <454402.patch.a3f9461a02f7@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.patch.a3f9461a02f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2455989519
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
> @@ -18,12 +20,15 @@ let
> [...]
> +  xnu = apple-sdk_15.sourceRelease "xnu"; # Needed for `posix_spawn_secflag_options`
>  
>    privateHeaders = stdenvNoCC.mkDerivation {
>      name = "system_cmds-deps-private-headers";
>  
>      buildCommand = ''
> +      mkdir -p "$out/include/sys"
> +      '${lib.getExe AvailabilityVersions}' ${lib.getVersion apple-sdk} "$out"

This is unfortunate; `darwin.AvailabilityVersions` was a leaf package before this, and I was hoping we wouldn’t need it any more.

In particular, we don’t seem to need it here at all. The header only uses it to declare `thread_selfcounts`, which is available on macOS ≥ 12.4, and appears to be unused outside of XNU `.c` files – a `libmalloc` tool uses it, but declares the function itself, with no annotations.

The normal availability headers already provide empty stubs for `__SPI_AVAILABLE`, `__SPI_DEPRECATED`, and `__SPI_DEPRECATED_WITH_REPLACEMENT`, so we can patch out the `#include` without ill effect:
```diff
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
index 934213c73b..5c1afe0319 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -26,9 +26,6 @@
     name = "system_cmds-deps-private-headers";
 
     buildCommand = ''
-      mkdir -p "$out/include/sys"
-      '${lib.getExe AvailabilityVersions}' ${lib.getVersion apple-sdk} "$out"
-
       install -D -t "$out/include/CFOpenDirectory" \
         '${OpenDirectory}/Core/CFOpenDirectoryPriv.h' \
         '${OpenDirectory}/Core/CFODTrigger.h'
@@ -87,6 +84,8 @@
         '${xnu}/bsd/sys/resource_private.h' \
         '${xnu}/bsd/sys/spawn_internal.h' \
         '${xnu}/bsd/sys/stackshot.h'
+      substituteInPlace "$out/include/sys/resource_private.h" \
+        --replace-fail '#include <AvailabilityInternalPrivate.h>' ""
 
       cat <<EOF > "$out/include/sys/kdebug.h"
       #pragma once
```
We already do something similar in `darwin.dyld`, although admittedly that scares me a little more as it lists macOS 15:
```bash
    substituteInPlace include/mach-o/utils_priv.h \
      --replace-fail 'SPI_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0))' ""
```
It seems like if we want to keep these annotations, then we could just `#define` them to `__API_AVAILABLE` etc.:
```c
/*
 * SPI Availability
 *
 * These macros complement their API counterparts, and behave the same
 * for Apple internal clients.
 *
 * All SPI macros will be transformed to API_UNAVAILABLE for the public SDK
 * to prevent 3rd party developers from using the symbol.
 *
 * SPI_AVAILABLE
 * <rdar://problem/37321035> API_PROHIBITED should support version numbers too
 * <rdar://problem/40864547> Define SPI_AVAILABLE as an alternative to API_PROHIBITED
 *
 * SPI_DEPRECATED
 * SPI_DEPRECATED_WITH_REPLACEMENT
 * <rdar://problem/41506001> For parity, define SPI_DEPRECATED to provide an SPI variant of API_DEPRECATED
 */ 
```
But anyway, if we do want to keep using `darwin.AvailabilityVersions` here rather than just patching out the `#include`, then we’ll want the following patch from when I cherry‐picked an earlier version of these bumps to test locally:
```diff
diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
index 57a3802bdc..74e41af378 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   mkAppleDerivation,
   unifdef,
+  bashNonInteractive,
 }:
 
 let
@@ -23,6 +24,8 @@
 
   nativeBuildInputs = [ unifdef ];
 
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     runHook preBuild
 
```
Otherwise `gen-headers` doesn’t get its shebang patched, and the build breaks inside the sandbox:
```
system_cmds-deps-private-headers> /nix/store/lwx395p0qr7m1nds2p05dp355xxfglzn-bootstrap-stage1-stdenv-darwin/setup: /nix/store/jm3qfvpwibbijhxfgml6pyfd2pqlqxyb-AvailabilityVersions-151/bin/gen-headers: /usr/bin/env: bad interpreter: Operation not permitted
```
