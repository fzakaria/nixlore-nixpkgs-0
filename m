From: "jchan-legendpower" <jchan-legendpower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Mon, 05 Jan 2026 20:34:50 +0000
Message-ID: <447520.c3711997250@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3711997250
X-GitHub-Login: jchan-legendpower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on latest commit [0974c83](https://github.com/NixOS/nixpkgs/pull/447520/commits/0974c8306dfef3c5ad93d90a4ed40a651c4202b2) fail with
```
error: Package ‘newlib-cygwin-3.6.4’ in /home/nixos/repos/nixpkgs/pkgs/os-specific/cygwin/newlib-cygwin/default.nix:80 is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-linux"
         package.meta.platforms = [
           "i686-cygwin"
           "x86_64-cygwin"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```

Build starts with `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` but eventually fails with 
```
error: output '/nix/store/vjbma01vxfwhfnrhcr5ld4392714majx-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/j81jfrz3m06r02wjxaxsvcmskq5y9ybf-binutils-wrapper-2.44
         /nix/store/k9frycgpzbpzfsx1qh979z51qi6kj4xf-newlib-cygwin-headers-3.6.4
         /nix/store/xymm7q39446qmj6dxq4vvm9kdyrmr3xi-w32api-headers-13.0.0
error: 1 dependencies of derivation '/nix/store/48yqv6vqz1k8av863hvynr26fg723qbf-newlib-cygwin-3.6.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ifa0325fix26dk2648n5jh8gi18gphql-tarball.drv' failed to build
```
