From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sun, 03 May 2026 14:56:03 +0000
Message-ID: <515907.rc3178286640@nixpkgs.nixlore.dev>
In-Reply-To: <515907.r4216440953@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.r4216440953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3178286640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/simplelogin.nix b/nixos/modules/services/mail/simplelogin.nix
> @@ -0,0 +1,536 @@
> [...]
> +        Path to a file containing extra environment variables for secrets and
> +        overrides, loaded after the generated config. Useful for supplying
> +        credentials that should not appear in the Nix store.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrsOf types.anything;

Use `freeformType` and put most options in here. See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md.
