From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Tue, 10 Feb 2026 21:38:24 +0000
Message-ID: <488523.rc2790415150@nixpkgs.nixlore.dev>
In-Reply-To: <488523.rc2785046903@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev> <488523.rc2785046903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#discussion_r2790415150
X-GitHub-Login: nikstur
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

Done
