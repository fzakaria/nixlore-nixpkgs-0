From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Thu, 07 May 2026 23:06:16 +0000
Message-ID: <438722.rc3205177404@nixpkgs.nixlore.dev>
In-Reply-To: <438722.rc3198309033@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.rc3198309033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r3205177404
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
> @@ -0,0 +1,73 @@
> [...]
> +    flags = mkOption {
> +      type = types.listOf types.str;
> +      default = [ ];
> +      example = [ "--max-items 10" ];
> +      description = "Flags to pass to stash watch.";
> +    };
> +
> +    filterFile = mkOption {

am I not already using `types.listOf types.str` here for the args?

if you're talking about the filterFile, it is done this way because some users may wish to have a regex string which contains specific patterns of their passwords, and would therefore not want to expose those in their config. These users can instead easily use a secrets manager like agenix to pass the filterFile through instead.
