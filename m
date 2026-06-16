From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 16 Jun 2026 21:29:57 +0000
Message-ID: <531455.rc3424150653@nixpkgs.nixlore.dev>
In-Reply-To: <531455.rc3415819816@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.rc3415819816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3424150653
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -364,59 +642,54 @@ in
> [...]
> +                "${cfg.bind}"
> +                "--pythonpath"
> +                "${finalPackage}/opt/netbox/netbox"
> +              ]
> +              ++ cfg.gunicornArgs
> +            );
>              PrivateTmp = true;
> +            RuntimeDirectory = "netbox";

Oh, yeah you are right, I have nginx running under the netbox. Maybe add netbox as a member to the nginx group when we enable the nginx integration?
