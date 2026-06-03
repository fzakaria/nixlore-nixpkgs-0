From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 10:35:06 +0000
Message-ID: <514575.rc3347755472@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3347372681@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3347372681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347755472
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

Yes, I also prefer a follow up in this case. I hoped we could get away by only changing `pnpm-fixup-state-db`.
