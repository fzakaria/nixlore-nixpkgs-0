From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Thu, 06 Aug 2026 16:48:53 +0000
Message-ID: <548689.rc3730598049@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3701790133@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3701790133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3730598049
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -72,177 +17,262 @@ in
> [...]
> +            static-source.enable = lib.mkOption {
> +              type = lib.types.bool;
> +              default = cfg.staticLocation != null;
> +              defaultText = lib.literalExpression "config.geoclue2.staticLocation != null";
> +              description = ''
> +                Enable the static source.  If you make use of this source, you
> +                probably should disable other location sources so they won't
> +                override the configured static location.

Not strictly necessary because `types.nullOr` has `emptyValue.value = null;`, but I guess it ought to be in the documentation.
