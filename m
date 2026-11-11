From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Wed, 11 Nov 2026 17:03:13 +0000
Message-ID: <582670.rc4540854190@nixpkgs.nixlore.dev>
In-Reply-To: <582670.patch.3f1259cfc05f@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.patch.3f1259cfc05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4540854190
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -644,7 +649,11 @@ in
>          "${pkgs.bashNonInteractive}/bin"
>        ]
>        ++ jobScripts
> -      ++ [ unitEnv ]
> +      ++ [
> +        unitEnv
> +        # initrdBin packages may be referenced by store path
> +        initrdBinEnv

This seems like a change in behaviour, right?
