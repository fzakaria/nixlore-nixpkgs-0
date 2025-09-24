From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rust-motd: Add fail2ban to path
Date: Wed, 24 Sep 2025 19:22:52 +0000
Message-ID: <433471.rc2376829409@nixpkgs.nixlore.dev>
In-Reply-To: <433471.patch.1d49b8aba6fb@nixpkgs.nixlore.dev>
References: <433471@nixpkgs.nixlore.dev> <433471.patch.1d49b8aba6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433471#discussion_r2376829409
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -113,7 +113,9 @@ in
>        }
>      ];
>      systemd.services.rust-motd = {
> -      path = with pkgs; [ bash ];
> +      path =
> +        with pkgs;
> +        [ bash ] ++ lib.optional (cfg.settings ? fail_2_ban && cfg.settings.fail_2_ban != { }) fail2ban;

```suggestion
        [ bash ] ++ lib.optional (cfg.settings.fail_2_ban or {} != { }) fail2ban;
```
