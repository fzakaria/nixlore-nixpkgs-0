From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sun, 06 Sep 2026 00:33:04 +0000
Message-ID: <545231.rc3942507383@nixpkgs.nixlore.dev>
In-Reply-To: <545231.rc3649455056@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.rc3649455056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3942507383
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -39,24 +39,35 @@ let
> [...]
> +      ];
> +
>    greeterScript = pkgs.writeShellScriptBin "dms-greeter-start" ''
>      export PATH=$PATH:${
>        makeBinPath [
>          cfg.quickshell.package
>          compositorPkg
> +        pkgs.glib # provides gdbus, used by the fprintd hardware probe and portal reads

> Now that I think about it, this would mean manually wrapping the package itself... For cleanliness, we could keep this here. What do you think? Having quickshell and glib at the package level is the more correct way though.

I think it'd be better to have these directly wrapped in the package if possible, but I wouldn't stop merging it for now if not.
