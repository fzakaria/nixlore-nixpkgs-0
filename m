From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Tue, 10 Nov 2026 19:02:14 +0000
Message-ID: <571142.rc4529227031@nixpkgs.nixlore.dev>
In-Reply-To: <571142.patch.cf4da14a338e@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev> <571142.patch.cf4da14a338e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#discussion_r4529227031
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -322,7 +322,14 @@ lib.makeOverridable (
> [...]
> -      KRUSTFLAGS = lib.optionalString withRust "--remap-path-prefix ${rustPlatform.rustLibSrc}=/";
> +      KRUSTFLAGS = lib.optionalString withRust (
> +        "--remap-path-prefix ${rustPlatform.rustLibSrc}=/"
> +        # Apply the equivalent of upstream commit
> +        # dda135077ecc9f15c407f094dcfe7800376be867 to older versions to
> +        # avoid cyclic output dependency issues when building
> +        # uncompressed kernel images.
> +        + lib.optionalString (lib.versionOlder version "7.0") " --remap-path-prefix=${placeholder "dev"}/lib/modules/${modDirVersion}/source/= --remap-path-scope=macro"

Re: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6772530951

Upstream commit says:

> This change can be validated by building a kernel with O=, strip debug info
> on vmlinux, and then check if the absolute path exists in `strings
> vmlinux`, e.g. `strings vmlinux |grep \/home`.

Looking at `$out/vmlinux` post-`postFixup` (copied back to `$keepRoot`, if there's an option to keep outputs with a dependency cycle then I haven't found it yet…):
```
↪ strings /nix/var/nix/b/13znmgr9hk3s2gbylin96zv2b3/b/tmp.x3KPXAgSPi/vmlinux.out | grep lib/modules/6.18.55/source | head -n5
/nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory/trampoline_64.S
/nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory
/nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/kernel/vdso
/nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/lib/vdso
/nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/include/asm/vdso
```

Edit: Nope, that's not it. Dependency cycle also happens on 7.x…
