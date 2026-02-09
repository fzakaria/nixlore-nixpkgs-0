From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Mon, 09 Feb 2026 23:33:17 +0000
Message-ID: <488523.rc2785046903@nixpkgs.nixlore.dev>
In-Reply-To: <488523.patch.4aae99b7d791@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev> <488523.patch.4aae99b7d791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#discussion_r2785046903
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -683,12 +715,7 @@ in
> [...]
>        # util-linux is needed for the main fsck utility wrapping the fs-specific ones
> -      PATH = lib.makeBinPath (
> -        config.system.fsPackages
> -        ++ [ cfg.package.util-linux ]
> -        # systemd-ssh-generator needs sshd in PATH
> -        ++ lib.optional config.services.openssh.enable config.services.openssh.package
> -      );
> +      PATH = lib.makeBinPath (config.system.fsPackages ++ [ cfg.package.util-linux ]);

I think these packages now need to be added to `generatorPath`. For instance, `systemd-fstab-generator` determines whether to create `systemd-fsck` units based on whether it finds the necessary `fsck` binaries, which it checks for on `PATH` if it can, or falls back to the internal `char* default_PATH(void)` function that I believe `0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch` patches to just be `$out/bin/`. i.e. we won't get `systemd-fsck` units without `systemd-fstabn-generator` having `fsck.foo` on `PATH` for `fsType = "foo";` or `fsck` on `PATH` for `fsType = "auto";`. See: https://github.com/systemd/systemd/blob/9ca433482f2281d71718718705ca8cd3bf562ad6/src/shared/generator.c#L315-L333
