From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 09:30:51 +0000
Message-ID: <514575.rc3347372681@nixpkgs.nixlore.dev>
In-Reply-To: <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347372681
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -52,9 +52,20 @@ in
> [...]
> +              if nodejs-slim ? paths && builtins.isList nodejs-slim.paths then
> +                # If nodejs-slim has a list `paths` attribute, it's likely a simlinkJoin
> +                nodejs-slim
> +              else
> +                # Otherwise we need to recreate one by overriding the default one
> +                pnpm-fixup-state-db.nodejs.override {
> +                  inherit nodejs-slim;
> +                };

Maybe `pnpm-fixup-state-db` should explicitly take `nodejs-slim.npm` as a native build input rather than trying to detect if pnpm got `nodejs` or `nodejs-slim`?
