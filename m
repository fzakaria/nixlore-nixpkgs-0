From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 08 Sep 2026 12:40:48 +0000
Message-ID: <552103.rc3957983027@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3957983027
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +    };
> +
> +    environmentFile = lib.mkOption {
> +      description = ''
> +        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
> +        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
> +
> +        This can be used to pass secrets and basic config to Stalwart without putting them in the Nix store.

```suggestion
        This can be used to pass basic config data to Stalwart without putting them in the Nix store.
```
We shouldn't advise users to make use of bad security practises. For secrets, systemd's credential handling is the way to go.
