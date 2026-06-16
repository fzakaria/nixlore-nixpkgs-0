From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 11:18:15 +0000
Message-ID: <532071.rc3420263361@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3420263361
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -132,7 +140,22 @@ in
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = lib.getExe cfg.package;
> +        LoadCredential = [
> +          "API_KEY_PEPPER:${cfg.pepperFile}"
> +        ];
> +        ExecStart = lib.getExe (

I think you can use `systemd.services.<name>.script` here to skip the `getExe` and the `writeShellApplication`.
