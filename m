From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Mon, 11 May 2026 06:01:39 +0000
Message-ID: <517703.rc3216636225@nixpkgs.nixlore.dev>
In-Reply-To: <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3216636225
X-GitHub-Login: LuckShiba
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

This right here seems to be incorrect, it breaks using it with `niri`:
```
error: cannot coerce a function to a string: «lambda attrByPath @ «github:NixOS/nixpkgs/002ee6ab28d3e944f03ea883dbcbe82482a42332?narHash=sha256-Fw1zUt5De1G6mOs0XAaWAkMv%2BESSZ392GTXGbYOWaf0%3D»/lib/attrsets.nix:88:15»
```

Because `attrByPath` takes three arguments (`attrPath: default: set:`).

I think here using `config.programs.${cfg.compositor.name}.package` would be more appropriated.
