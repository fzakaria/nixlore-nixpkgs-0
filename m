From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 08:17:22 +0000
Message-ID: <555141.rc3922489705@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3922489705
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/service.nix b/pkgs/by-name/op/opengist/service.nix
> @@ -0,0 +1,79 @@
> [...]
> +          Supported options can be found in the [example config](https://github.com/thomiceli/opengist/blob/master/config.yml). [Most setings](https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md) can also be set from the environment file.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.opengist = {

systemd.services should be gated behind `lib.optionalAttrs (options ? systemd) {`

and use `process.argv` which is the generic way to run it independent of the presense of `systemd`.
