From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: RFC42 treatment
Date: Mon, 25 May 2026 11:20:41 +0000
Message-ID: <523955.rc3297828547@nixpkgs.nixlore.dev>
In-Reply-To: <523955.patch.ed25c2d39a43@nixpkgs.nixlore.dev>
References: <523955@nixpkgs.nixlore.dev> <523955.patch.ed25c2d39a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523955#discussion_r3297828547
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -95,18 +99,116 @@ in
> [...]
> +            drm = mkOption {
> +              type = types.nullOr types.str;
> +              default = if cfg.hwRender then "on" else null;
> +              defaultText = lib.literalExpression ''
> +                if config.services.kmscon.hwRender then "on" else null
> +              '';
> +              description = "Use DRM if available.";
> +            };

```suggestion
```
