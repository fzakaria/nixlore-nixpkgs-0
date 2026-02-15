From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 14:30:47 +0000
Message-ID: <490608.rc2809393155@nixpkgs.nixlore.dev>
In-Reply-To: <490608.rc2809362043@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev> <490608.rc2809362043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#discussion_r2809393155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -107,9 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
>          ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
>        done
>      ''
> +    # See comment at configureFlags
> +    + lib.optionalString removeStaticLib ''
> +      rm $out/lib/libz${stdenv.hostPlatform.extensions.staticLibrary}

> This will leave `libz.dll.a` when cross-compiling to windows. Probably not a big deal since this was also the case when we moved `.a` manually to `static` output but it's a bit ugly.

I too thought about this. I think I'm fine with it too, but do you think a comment would help here?
