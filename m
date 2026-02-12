From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genefer: init at 25.12.0
Date: Thu, 12 Feb 2026 00:24:15 +0000
Message-ID: <474889.rc2796184706@nixpkgs.nixlore.dev>
In-Reply-To: <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
References: <474889@nixpkgs.nixlore.dev> <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474889#discussion_r2796184706
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genefer/package.nix b/pkgs/by-name/ge/genefer/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    BOINC_ROOT_DIR=$(realpath boinc_build/boinc-client_release-*)
> +
> +    pushd $BOINC_ROOT_DIR
> +    ./_autosetup
> +    ./configure --disable-server --disable-client --disable-manager
> +    make -C lib -j$NIX_BUILD_CORES
> +    make -C api -j$NIX_BUILD_CORES
> +    popd

Can't we use the nixpkgs's version of boinc?
