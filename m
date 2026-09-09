From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: add restartTrigger for env file
Date: Wed, 09 Sep 2026 15:45:30 +0000
Message-ID: <534319.rc3970362346@nixpkgs.nixlore.dev>
In-Reply-To: <534319.rc3948936768@nixpkgs.nixlore.dev>
References: <534319@nixpkgs.nixlore.dev> <534319.rc3948936768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534319#discussion_r3970362346
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -105,6 +105,9 @@ in
>        environment = {
>          HOME = "/var/lib/private/newt";
>        };
> +      # restart on rebuild if the env file has changed
> +      restartTriggers = [ cfg.environmentFile ];

~~This *should* be covered. When the path to the envvar file changes, the unit will be different between the generations, and the switching should automatically conclude that the unit needs a restart.~~

Right, the other path is static. Yeah no, that's a bit problematic. The code only considers the provided path as a literal string, it doesn't follow or resolve any paths.

I'm only familiar with sops-nix, but they have the same problem. There you can register a list of units to be restarted when the secret changes in the sops module itself. Maybe agenix has something similar?
