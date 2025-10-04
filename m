From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2raya: add extraArgs option
Date: Sat, 04 Oct 2025 23:50:48 +0000
Message-ID: <440949.rc2404210658@nixpkgs.nixlore.dev>
In-Reply-To: <440949.patch.73b4f4f3457b@nixpkgs.nixlore.dev>
References: <440949@nixpkgs.nixlore.dev> <440949.patch.73b4f4f3457b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440949#discussion_r2404210658
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -50,7 +61,7 @@ in
>  
>          serviceConfig = {
>            User = "root";
> -          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
> +          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} ${cfg.extraArgs}";

```suggestion
          ExecStart = toString [
            (getExe (cfg.package.override { v2ray = cfg.cliPackage; }))
            "--log-disable-timestamp"
            cfg.extraArgs
          ];
```

The flag should probably be added regardless of `extraArgs` - according to the description it's "Intended for use with systemd/journald", which is how we're running it here.

The list also needs to be concatenated properly (I'm a bit surprised the CI eval check even passed like this), and while we're at it we might as well put everything into a list instead of doing string interpolation.
