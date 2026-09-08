From: "codevogel" <codevogel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Unity 6000.6+ crashes on project open ( shader compiler can't find libtinfo.so.6 )
Date: Tue, 08 Sep 2026 12:37:55 +0000
Message-ID: <561247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561247
X-GitHub-Login: codevogel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since Unity 6000.6, opening or creating any project through `unityhub` on NixOS
crashes the Editor with
```
shader compilation initialization error: Failed to get ipc connection from UnityShaderCompiler shader compiler!  Error code 0x80000008 (Timed out)
```
Launching Unity directly from the FHS-wrapped `unityhub` reproduces it every time. The crash
happens before the project even finishes loading.

Further investigation shows that this timeout is actually caused by `libtinfo.so.6` cannot be found.

### Steps to reproduce

1. Install the Unity 6000.6 Editor (or, likely, any later Editor version)
2. Attempt to create a new local project (I tried both the URP 2D and 3D templates)
3. Open the project
4. Somewhere during the project creation, the Editor will hang and then crash, reporting the above error.

### Expected behaviour

Unity can create the project as normal (ShaderCompilation can find the right lib)

### Screenshots

_No response_

### Relevant log output
```console
Editor.Log (under `<project_dir>/Logs`) lists:


/…/Editor/Data/Tools/UnityShaderCompiler: error while loading shared libraries:
  libtinfo.so.6: cannot open shared object file: No such file or directory
Failed to get ipc connection from UnityShaderCompiler shader compiler!
  Error code 0x80000008 (Timed out).
Shader compiler: failed to launch and initialize compiler executable, even after 10 retries
Shader compiler initialization error: Failed to get ipc connection from
  UnityShaderCompiler shader compiler! Error code 0x80000008 (Timed out).
Caught fatal signal - signo:11 code:1 errno:0 addr:0x40
```
### Additional context

I think I found a resolution to this problem looking at #419634

First I tried to add an `extraLibs` override for `ncurses`;
```nix
{
  lib,
  config,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.my.features.apps.dev.unityhub.enable {
    environment.systemPackages = [
      (pkgs.unityhub.override {
        extraLibs = pkgs: [ pkgs.ncurses ];
      })
    ];
  };
}
```
This lists the file in the FHS rootfs , but I was still getting the same error.
With a bit of digging using LLMs, I was reported:

> The file does end up on disk in the FHS rootfs
> (`/usr/lib64/libtinfo.so.6`, a directory that's on `/etc/ld.so.conf`'s search
> list) — but the dynamic linker still reports it as `not found`:
>
> ```
> $ unityhub-fhs-env bash -c 'ldd .../UnityShaderCompiler | grep tinfo'
> 	libtinfo.so.6 => not found
> 
> $ unityhub-fhs-env bash -c 'find /usr/lib64 -iname "libtinfo*"'
> /usr/lib64/libtinfo.so.6          # it's right there
> 
> $ unityhub-fhs-env bash -c 'ldconfig -p | grep tinfo'
> (nothing — not indexed)
> ```
>
> That's because `build-fhsenv-bubblewrap`'s runtime bwrap invocation replaces
> `/etc/ld.so.cache` with a symlink to plain `${glibc}/etc/ld.so.cache` (see the
> comment in `pkgs/build-support/build-fhsenv-bubblewrap/default.nix`, referencing
> #100655) — a cache that's completely independent of the FHS environment's own
> package closure. So *any* library added via `targetPkgs`/`multiPkgs`/`extraLibs`
> that isn't already reachable through a hardcoded default search path is
> invisible to `ldconfig`-based lookups, no matter what's added to the package
> list. The only thing that reliably works is `LD_LIBRARY_PATH`:
>
> ```
> $ env LD_LIBRARY_PATH=/usr/lib64 unityhub-fhs-env bash -c 'ldd .../UnityShaderCompiler | grep tinfo'
> 	libtinfo.so.6 => /usr/lib64/libtinfo.so.6 (0x…)   ✓
> ```
>
> Setting `LD_LIBRARY_PATH=/usr/lib:/usr/lib64` for the `unityhub` process
> (propagates through bwrap into the sandbox) fixes the crash end-to-end —
> project creation and shader warm-up complete normally.

I can confirm that running with `LD_LIBRARY_PATH=/usr/lib64 unityhub` has indeed resolved this issue, and I can launch 6000.6 with no further issues.

As per the Automation/AI-policy, I will only report upon this possible resolution path as opposed to opening an AI-generated PR to address this. I will include the diff it suggested against https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/un/unityhub/package.nix , in case it helps anyone:
```
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 14c30e7..a1b2c3d 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -103,6 +103,10 @@ stdenv.mkDerivation rec {
         # Unity Editor 6000 specific dependencies
         harfbuzz
         vulkan-loader
+
+        # Unity 6000.6+ shader compiler (DXC/LLVM-based UnityShaderCompiler,
+        # links against libdxcompiler.so) dependency
+        ncurses

         # Unity Bug Reporter specific dependencies
         libice
@@ -128,10 +132,18 @@ stdenv.mkDerivation rec {

     # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
     # which we don't need and overwrite with our own wrapper that uses the fhs env.
+    #
+    # buildFHSEnv's runtime /etc/ld.so.cache is a generic glibc cache, not one
+    # built from this FHS env's package closure (see
+    # pkgs/build-support/build-fhsenv-bubblewrap/default.nix), so libraries
+    # from multiPkgs/extraLibs that aren't on a hardcoded default search path
+    # (e.g. ncurses' libtinfo.so.6, above) are never found by the dynamic
+    # linker via ldconfig. Set LD_LIBRARY_PATH explicitly so they resolve.
     makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/opt/unityhub/unityhub \
       --add-flags $out/opt/unityhub/unityhub-bin \
-      --argv0 unityhub
+      --argv0 unityhub \
+      --set LD_LIBRARY_PATH /usr/lib:/usr/lib64

     mkdir -p $out/bin
     ln -s $out/opt/unityhub/unityhub $out/bin/unityhub
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.49, NixOS, 26.11 (Zokor), 26.11.20260907.dc5d91f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/byjzdjpvrh042l85fmnvrd3c9hlqaygf-source`

### Notify maintainers

@huantianad

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561247
