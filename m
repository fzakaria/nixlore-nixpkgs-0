From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 12:14:54 +0000
Message-ID: <508608.rc3665391558@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653418313@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653418313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3665391558
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -47,6 +56,24 @@ let
> [...]
>    ];
> +  # newuidmap opens these with O_NOFOLLOW, no symlinks in /etc.
> +  subIdFiles = [
> +    "subuid"
> +    "subgid"
> +  ];
> +  # Bind-mount into /etc when /etc is writable but the files live elsewhere.
> +  bindSubIdFiles = !cfg.static && !immutableEtc && cfg.passwordFilesLocation != "/etc";

done
