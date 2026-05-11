From: "Michael-C-Buckley" <Michael-C-Buckley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Mon, 11 May 2026 10:58:14 +0000
Message-ID: <517703.rc3218320241@nixpkgs.nixlore.dev>
In-Reply-To: <517703.rc3216636225@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.rc3216636225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3218320241
X-GitHub-Login: Michael-C-Buckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -24,13 +23,26 @@ let
> [...]
>          cfg.quickshell.package
> -        config.programs.${cfg.compositor.name}.package
> +        # Miracle's current options does not have a package option, so manually set if enabled
> +        (
> +          if cfg.compositor.name == "miracle-wm" then
> +            pkgs.miracle-wm
> +          else
> +            lib.attrByPath [

Cured this one and retested the all the compositors again.  I did see labwc was supported via the DMS script so I added that as well.  I booted all them again and they all worked except for miracle-wm, which gives a flashing cursor screen for me.  Odd, that the derivation for the greeter script produced the right result.  If it does not work on your end as well, I may slash it and just add mango and labwc, which will not necessitate the logic exceptions that miracle brought in anyway.
