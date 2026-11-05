From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Thu, 05 Nov 2026 13:22:04 +0000
Message-ID: <556271.rc4480947072@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc4420901435@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc4420901435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4480947072
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,22 @@ pnpmConfigHook() {
> [...]
>  fi
> +
> +# This does not replace deletions of .modules.yaml made before a package's
> +# own `pnpm prune`: pnpm reads that file to decide how to prune.
> +pnpmStripInstallState() {
> +    local output
> +    for output in $(getAllOutputNames); do
> +        [ -e "${!output}" ] || continue

`$dev` does not exist yet at postFixup when nothing is installed into it, so without the check `emmet-language-server.overrideAttrs (o: { outputs = [ "out" "dev" ]; })` fails with `find: '/nix/store/...-emmet-language-server-2.8.0-dev': No such file or directory`, where the base builds it.
