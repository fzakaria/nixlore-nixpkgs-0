From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncdu: 2.10.0 -> 2.11.0, enable system integration options
Date: Fri, 07 Aug 2026 06:07:32 +0000
Message-ID: <549828.rc3733783682@nixpkgs.nixlore.dev>
In-Reply-To: <549828.rc3732406787@nixpkgs.nixlore.dev>
References: <549828@nixpkgs.nixlore.dev> <549828.rc3732406787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549828#discussion_r3733783682
X-GitHub-Login: Defelo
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

Yeah, ideally the zig hook should take care of creating this symlink, but currently it doesn't. And this is what basically all other zig 0.16 packages are doing as well
