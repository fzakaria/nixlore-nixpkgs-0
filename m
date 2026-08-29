From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 17:39:51 +0000
Message-ID: <556271.rc3887235211@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887235211
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,20 @@ pnpmConfigHook() {
> [...]
>    postConfigureHooks+=(pnpmConfigHook)
>  fi
> +
> +pnpmStripInstallState() {
> +    local output
> +    for output in $(getAllOutputNames); do
> +        [ -e "${!output}" ] || continue
> +        # Delete impure files. Contains references to build dir and wall clock timestamp.

What is wall clock? Why not use the same term as in the docs, or maybe, simply write a comment like `see doc/language-frameworks/javascript.section.md description of pnpmConfigHook`.
