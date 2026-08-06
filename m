From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncdu: 2.10.0 -> 2.11.0, enable system integration options
Date: Thu, 06 Aug 2026 23:28:10 +0000
Message-ID: <549828.rc3732406787@nixpkgs.nixlore.dev>
In-Reply-To: <549828.patch.040998365b2e@nixpkgs.nixlore.dev>
References: <549828@nixpkgs.nixlore.dev> <549828.patch.040998365b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549828#discussion_r3732406787
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
> @@ -39,26 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    for file in ${finalAttrs.deps}/*; do
> -       dir="zig-system-dir/$(basename "$file" .tar.gz)"
> -       mkdir -p "$dir"
> -
> -       tar -xzf "$file" -C "$dir" --strip-components=1
> -    done
> +  postConfigure = ''
> +    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"

https://github.com/NixOS/nixpkgs/blob/70a9c9eeda59b146162b2718047e4d37ce0b0143/pkgs/development/compilers/zig/fetcher.nix#L25-L39

Fetcher seems to already move the stuff, however it probably wont build without this right?
