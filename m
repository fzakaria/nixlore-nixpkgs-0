From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sun, 24 May 2026 17:35:35 +0000
Message-ID: <492722.rc3295049092@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3294832342@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3294832342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3295049092
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -160,22 +158,23 @@ in
> [...]
> -        ];
> -        defaultText = ''
> -          The packaged signing keys from {option}`services.guix.package`.
> +        # defaults are set in `config` for consistent priority
> +        default = lib.literalExpression ''
> +          [
> +            "''${config.services.guix.package}/share/guix/ci.guix.gnu.org.pub"
> +            "''${config.services.guix.package}/share/guix/bordeaux.guix.gnu.org.pub"

these are strings generated for the docs, where it should be precise _what_ `.package` is used
