From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:19:59 +0000
Message-ID: <470575.rc2715631154@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715631154
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +        example = lib.literalExpresion ''
> +          {
> +            modifier = "MODKEY|ShiftMask";
> +            key = "XK_q";
> +            function = "quit";
> +            argument = "0";
> +          }
> +        '';

```suggestion
        example = [
          {
            modifier = "MODKEY|ShiftMask";
            key = "XK_q";
            function = "quit";
            argument = "0";
          }
        ];
```
This definitely doesn't need to be defined in a string, same with all the other `submodule`/`listOf submodule` examples, and with all the `lib.literalExpression false`/`lib.literalExpression [ ]`/etc. `lib.literalExpression` is only for when you need a specific formatting or want to include comments in the example and takes a string as the argument, if you don't need that you can just use the value directly.

You can check out how the docs will look by building them with `nix-build nixos/release.nix -A manual`, then opening `share/doc/nixos/options.html` in the resulting path (see [docs](https://nixos.org/manual/nixos/unstable/#sec-contributing-options))
