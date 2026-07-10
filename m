From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: Add deep options merging to deferredModule
Date: Fri, 10 Jul 2026 12:59:10 +0000
Message-ID: <540333.rc3559063474@nixpkgs.nixlore.dev>
In-Reply-To: <540333.patch.7cef6c8e2ca3@nixpkgs.nixlore.dev>
References: <540333@nixpkgs.nixlore.dev> <540333.patch.7cef6c8e2ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540333#discussion_r3559063474
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -475,6 +476,14 @@ checkConfigOutput '"beta"' config.nodes.foo.settingsDict.c ./deferred-module.nix
> [...]
> +# deep options
> +checkConfigOutput '^"merged-default"$' config.final.merged ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix
> +checkConfigOutput '^"nested-default"$' config.final.nested ./declare-deferred-module.nix ./declare-deferred-module-nested-option.nix
> +checkConfigOutput '^"deep-default"$' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-deep-option.nix
> +checkConfigOutput '^"merged"$' config.final.merged ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
> +checkConfigOutput '^"nested"$' config.final.nested ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
> +checkConfigOutput '^"deep"$' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
> +checkConfigError 'The option .deep. in .*/declare-deferred-module-deep-option.nix. is already declared in .*/declare-deferred-module-deep-option-duplicate.nix' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-deep-option.nix  ./declare-deferred-module-deep-option-duplicate.nix

It would be nice to display the option location as `deferred-module.deep`, instead of `deep`, like with submodules. But that's out of scope for this PR.
