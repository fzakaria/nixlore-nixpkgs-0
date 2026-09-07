From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: add restartTrigger for env file
Date: Mon, 07 Sep 2026 10:44:17 +0000
Message-ID: <534319.rc3948936768@nixpkgs.nixlore.dev>
In-Reply-To: <534319.patch.5158efb1e798@nixpkgs.nixlore.dev>
References: <534319@nixpkgs.nixlore.dev> <534319.patch.5158efb1e798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534319#discussion_r3948936768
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

I don't think this works as you intend it to.

The config switching machinery works by figuring out whether a unit should be reloaded, restarted or left as is by checking the diff between most fields in the units, and seeing if anything changed between generations. [There is a small list of fields excepted from the rules](https://github.com/NixOS/nixpkgs/blob/1831b4e08c6cccac6ea6dd542d9495cd937349c4/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L509-L526), but `EnvironmentFile` is not one of them.

Assuming the environment file's path changes, the service will restart by itself without `restartTriggers`. If the paths does not change but the content does, then `restartTriggers` won't save you either.
