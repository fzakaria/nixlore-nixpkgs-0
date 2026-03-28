From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 17:11:40 +0000
Message-ID: <504272.rc3005061899@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3003920356@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3003920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3005061899
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
> @@ -0,0 +1,178 @@
> [...]
> +          See the [upstream documentation](https://github.com/telemt/telemt/blob/main/docs/CONFIG_PARAMS.en.md) for available parameters.
> +        '';
> +      };
> +
> +      configFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        example = "/etc/secrets/telemt/config.toml";

Yes, but with `/run/secrets/telemt/config.toml` the user will lose their `config.toml` after a system reboot, which most of the time isn't what they want. For example, upstream uses `/etc/telemt/telemt.toml` in their docs.
