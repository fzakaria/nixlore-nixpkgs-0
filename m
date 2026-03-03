From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 03 Mar 2026 18:15:04 +0000
Message-ID: <495303.rc2879808692@nixpkgs.nixlore.dev>
In-Reply-To: <495303.patch.dea828c56967@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.patch.dea828c56967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r2879808692
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -366,6 +366,69 @@ let
>              done
>            '';
>      };
> +
> +  secretOptionType =
> +    let
> +      contractSecretsType = types.submodule {

from what i can tell the submodules look similar, with this one also providing `default` values.
would it cause recursion problems if such a module were just exposed in some mutually accessible location, be it at e.g. `contracts.secrets`?

`options.contracts` could be an option taking type `attrsOf deferredModule` or the like, so that on the `config` side we could then plug in your shared submodule for `contract.secrets`, then access that from both places that got it now.
