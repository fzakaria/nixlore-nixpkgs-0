From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: fix lua support
Date: Fri, 25 Sep 2026 10:55:41 +0000
Message-ID: <465246.rc4103830212@nixpkgs.nixlore.dev>
In-Reply-To: <465246.patch.28d56e13dabd@nixpkgs.nixlore.dev>
References: <465246@nixpkgs.nixlore.dev> <465246.patch.28d56e13dabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465246#discussion_r4103830212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
> @@ -61,6 +62,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      install/linux/install.sh -I $out
>  
> +    INSTALL_PATH=$out/lib64/doublecmd
> +
> +    install -vDm 555 ${lib.getLib lua}/lib/liblua.so.${lua.version} $INSTALL_PATH

Can we use a symlink here?
