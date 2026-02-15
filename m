From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 16:28:14 +0000
Message-ID: <490608.rc2809674514@nixpkgs.nixlore.dev>
In-Reply-To: <490608.rc2809362043@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev> <490608.rc2809362043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#discussion_r2809674514
X-GitHub-Login: marcin-serwin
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

I think comment would be useful to make it clear that it's intended. Alternatively we could also add code to remove it, either conditionally on `isWindows` or with `rm -f`.
