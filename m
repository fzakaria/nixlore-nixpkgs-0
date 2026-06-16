From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 16 Jun 2026 20:53:48 +0000
Message-ID: <531455.rc3423970362@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3423970362
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -586,55 +589,54 @@ in
> [...]
> +                "netbox.wsgi"
> +                "--bind"
> +                "${cfg.bind}"
> +                "--pythonpath"
> +                "${finalPackage}/opt/netbox/netbox"
> +              ]
> +              ++ cfg.gunicornArgs
> +            );

Reacting to your commit message: `toString [...]` doesn't do proper tokenization, it's equivalent to `lib.concatStringsSep " "`. To always generate a proper command line, you'd have to use `lib.escapeShellArgs` or `lib.cli.toCommandLineGNU`.
