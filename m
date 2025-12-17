From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 17 Dec 2025 08:22:52 +0000
Message-ID: <471062.rc2626050997@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2624412505@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2624412505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2626050997
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -164,6 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
>      fi
>    ''
>    + lib.optionalString enablePython ''
> +    echo "PYOSYS_USE_UV := 0" >> Makefile.conf

yosys switches to use uv (a Python package manager) to simplify building with a virtual environment. We don't want to use that since nix specifies all needed Python dependencies itself.
