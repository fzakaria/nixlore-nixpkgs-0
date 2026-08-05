From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Wed, 05 Aug 2026 19:18:35 +0000
Message-ID: <548713.rc3723358686@nixpkgs.nixlore.dev>
In-Reply-To: <548713.rc3721888401@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.rc3721888401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3723358686
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -770,9 +767,26 @@ rec {
> [...]
> +              done
> +              substitute ${script} $out/nix-support/setup-hook "''${setupHookSubstArgs[@]}"
> +            ''
> +          else
> +            ''
> +              substituteAll ${script} $out/nix-support/setup-hook
> +            ''
> +        )

Unless `__structuredAttrs` is set, we cannot pass in substitutions without flattening everything down to environment variables AFAIK? Is there a way to declare a single attribute as structured without touching the rest?

There's also still the lingering question about backwards compatibility with any envvar set outside `substitutions`.
