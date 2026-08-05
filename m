From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 05 Aug 2026 09:48:53 +0000
Message-ID: <548689.rc3719595240@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3701790133@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3701790133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3719595240
X-GitHub-Login: HeitorAugustoLN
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

Yes, I meant static-source.enable should be just [`false`](https://github.com/NixOS/nixpkgs/blob/ae3f0ce1f1010f21cb989bf1a645977c8b760c4d/nixos/modules/services/desktops/geoclue2.nix#L144) instead of the current condition. And as I said in https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716126669, we can change other source values defaults to disable if static source is enabled
