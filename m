From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mariokart64recomp
Date: Sun, 21 Dec 2025 17:08:24 +0000
Message-ID: <473021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473021
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build the src attribute

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/g89d42j5l10fm66ryz3r3swlgz44afmk-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xbql99zaclw1cci8spsx02bycs9hdd0x-source
       Last 25 log lines:
       > Receiving objects: 100% (264/264), 124.06 KiB | 593.00 KiB/s, done.
       > Resolving deltas: 100% (219/219), completed with 206 local objects.
       > From https://github.com/facebook/zstd
       >  * branch            0ff651dd876823b99fa5c5f53292be28381aee9b -> FETCH_HEAD
       > Submodule path 'lib/rt64/src/contrib/zstd': checked out '0ff651dd876823b99fa5c5f53292be28381aee9b'
       > remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
       > remote: Enumerating objects: 47, done.
       > remote: Counting objects: 100% (47/47), done.
       > remote: Compressing objects: 100% (23/23), done.
       > remote: Total 24 (delta 17), reused 2 (delta 0), pack-reused 0 (from 0)
       > Unpacking objects: 100% (24/24), 39.55 KiB | 570.00 KiB/s, done.
       > From https://github.com/DLTcollab/sse2neon
       >  * branch            706d3b58025364c2371cafcf9b16e32ff7e630ed -> FETCH_HEAD
       > Submodule path 'lib/sse2neon': checked out '706d3b58025364c2371cafcf9b16e32ff7e630ed'
       > Cloning into '/nix/store/xbql99zaclw1cci8spsx02bycs9hdd0x-source/lib/mk64/tools/asm-processor'...
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > fatal: clone of 'git@github.com:simonlindholm/asm-processor.git' into submodule path '/nix/store/xbql99zaclw1cci8spsx02bycs9hdd0x-source/lib/mk64/tools/asm-processor' failed
       > Failed to clone 'tools/asm-processor'. Retry scheduled
       > Cloning into '/nix/store/xbql99zaclw1cci8spsx02bycs9hdd0x-source/lib/mk64/tools/asm-processor'...
       > error: cannot run ssh: No such file or directory
       > fatal: unable to fork
       > fatal: clone of 'git@github.com:simonlindholm/asm-processor.git' into submodule path '/nix/store/xbql99zaclw1cci8spsx02bycs9hdd0x-source/lib/mk64/tools/asm-processor' failed
       > Failed to clone 'tools/asm-processor' a second time, aborting
       > fatal: Failed to recurse into submodule path 'lib/mk64'
       For full logs, run:
         nix log /nix/store/g89d42j5l10fm66ryz3r3swlgz44afmk-source.drv
```

### Additional context

Partially addresses #471645 

Also while we're here, these args aren't used:

```
❯ git diff
diff --git a/pkgs/by-name/ma/mariokart64recomp/package.nix b/pkgs/by-name/ma/mariokart64recomp/package.nix
index a692e9e3b3e4..2be78194412f 100644
--- a/pkgs/by-name/ma/mariokart64recomp/package.nix
+++ b/pkgs/by-name/ma/mariokart64recomp/package.nix
@@ -14,11 +14,9 @@
   SDL2,
   gtk3,
   vulkan-loader,
-  graphicsmagick,
   makeDesktopItem,
   n64recomp,
   directx-shader-compiler,
-  sdl_gamecontrollerdb,
   forceX11 ? false,
 }:
```

### System metadata

N/A

### Notify maintainers

@qubitnano 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473021
