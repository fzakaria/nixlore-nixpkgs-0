From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: the 64-bit client can't start games
Date: Sun, 19 Apr 2026 22:20:35 +0000
Message-ID: <505824.c4276944333@nixpkgs.nixlore.dev>
In-Reply-To: <505824@nixpkgs.nixlore.dev>
References: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4276944333
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is actually a nixpkgs issue as well, I threw Claude Code at the problem to see if there was some hacky patch to fix the issue (likely not an actual fix but could lead to identifying the problem and someone more knowledgeable coming up with a real fix). The below patch seems to fix the issue for me, Claude Code seems to claim that when running `ldconfig` it's trying to escape its container with symlinks.

For context here's the error original messages that I believe are relevant to this issue, particularly the `Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)` message.
```
pressure-vessel-wrap[131838]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[131838]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[131838]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[132015]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[132015]: W: Recovering by keeping our previous LD_LIBRARY_PATH
```
```diff
commit c7e667866df678293a0c857aa5baa0d5a9e0647f
Author: Sirius902 <10891979+Sirius902@users.noreply.github.com>
Date:   Sun Apr 19 14:12:45 2026 -0700

    buildFHSEnv: use real glibc ldconfig binary in rootfs
    
    Fixes ldconfig in nested containers where the rootfs is bind-mounted at
    a non-root path and nix store symlinks cannot resolve.
    
    https://github.com/ValveSoftware/steam-for-linux/issues/13031
    
    Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index 34d1e9c2fa1f..3ba64cc311cf 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -241,6 +241,11 @@ let
         ln -s /usr/${defaultLib} $out/usr/lib
         ln -s /usr/libexec $out/libexec
 
+        # Use the real glibc ldconfig binary for /usr/sbin/ldconfig.
+        # Nix store symlinks escape /run/host in nested containers.
+        rm -f $out/usr/sbin/ldconfig
+        cp ${pkgs.glibc.bin}/bin/ldconfig $out/usr/sbin/ldconfig
+
         # symlink 32-bit ld-linux so it's visible in /lib
         if [ -e $out/usr/lib32/ld-linux.so.2 ]; then
           ln -s /usr/lib32/ld-linux.so.2 $out/usr/lib64/ld-linux.so.2

```
