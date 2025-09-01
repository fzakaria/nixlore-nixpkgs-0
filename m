From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 17:58:53 +0000
Message-ID: <439102.rc2314419927@nixpkgs.nixlore.dev>
In-Reply-To: <439102.rc2314005458@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.rc2314005458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2314419927
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pbc";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
> +  };
> +

> Do you have an example derivation I can refer to ?

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/li/libx11/package.nix

except they have a $man output for manpages, but this library doesn't have those

and your snippet is an overthinking, just adding `"dev"` to outputs (like shown in the diff in the top comment) is enough, `mkDerivation` itself can guess how to organize the code
