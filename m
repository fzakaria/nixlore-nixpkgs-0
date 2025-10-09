From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Thu, 09 Oct 2025 03:59:44 +0000
Message-ID: <442841.rc2415509008@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2415509008
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,131 @@
> [...]
> +        The contents of the configuration file, as Python code.
> +
> +        Do not put your keyfile in here! Use the `keyFile` option.
> +      '';
> +      example = ''
> +        import os
> +
> +        ACCESS_CONTROL_ALLOW_ORIGIN_HEADER = os.environ["THUMBOR_ACCESS_CONTROL_ALLOW_ORIGIN_HEADER"]

You could alternatively set [`--use-environment`](https://github.com/thumbor/thumbor/blob/b9d3b5728c64998d6d67e119b219f1a68c299419/thumbor/console.py#L92-L96) and add an option for people to pass an `EnvironmentFile` to systemd for secrets? Not really required, but it seems a bit less error prone and fiddly, especially since you have to pass it the secrets through the environment anyway.
