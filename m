From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Wed, 23 Sep 2026 18:29:55 +0000
Message-ID: <550343.rc4085897106@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4085897106
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -6,292 +6,366 @@
> [...]
> +        display = lib.mkOption {
> +          default = ":${
> +            toString (if config.services.xserver.display == null then 0 else config.services.xserver.display)
> +          }";
> +          defaultText = lib.literalExpression ''
> +            ":''${toString (if config.services.xserver.displ(if config.services.xserver.display == null then 0 else config.services.xserver.display)}"
> +          '';
> +          description = "DISPLAY to send X11 notifications to.";

```suggestion
          type = lib.types.str;
          description = "DISPLAY to send X11 notifications to.";
```

I think the type was lost during refactoring.
