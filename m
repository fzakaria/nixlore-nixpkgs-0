From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 16:16:01 +0000
Message-ID: <537239.rc3514555177@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.1285f9d7a821@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.1285f9d7a821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3514555177
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +    settings = mkOption {
> +      type = lib.types.submodule {
> +        freeformType = format.type;
> +
> +        options = {
> +          ui.default-command = mkOption {
> +            type = lib.types.nullOr (lib.types.either lib.types.str (lib.types.listOf lib.types.str));
> +            example = "[\"log\", \"--reversed\"]";

This should either be an actual nix array or wrapped in `lib.literalExpression`
