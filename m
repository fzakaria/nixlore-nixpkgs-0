From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: fix fetcher with latest zlib-ng
Date: Sun, 15 Feb 2026 12:38:46 +0000
Message-ID: <490634.rc2809217253@nixpkgs.nixlore.dev>
In-Reply-To: <490634.patch.91e812f06989@nixpkgs.nixlore.dev>
References: <490634@nixpkgs.nixlore.dev> <490634.patch.91e812f06989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490634#discussion_r2809217253
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
> @@ -46,9 +47,22 @@ let
> [...]
> +          zlib =
> +            (zlib-ng.overrideAttrs (old: {
> +              patches = old.patches or [ ] ++ [
> +                # Yarn hashes the output of libzip(untar(tarball)), so the output of libzip
> +                # needs to be an exact match across versions, and this commit changes the
> +                # exact output. This is ridiculous, but such is life.
> +                (fetchpatch {
> +                  url = "https://github.com/zlib-ng/zlib-ng/commit/be819413be8a284b1827437006c0859644d0c367.patch";

Isn't it better to commit the patch file instead of fetching it?
