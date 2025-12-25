From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 11:00:55 +0000
Message-ID: <473065.rc2646866107@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2646866107
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
> @@ -44,17 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib/pkgconfig
>      cat <<EOF > $out/lib/pkgconfig/libblst.pc
>      prefix=$out
> -    exec_prefix=''\\''${prefix}
> -    libdir=''\\''${exec_prefix}/lib
> -    includedir=''\\''${prefix}/include
> +    exec_prefix=\''${prefix}

these look suspicious and might need another look from the maintainer
