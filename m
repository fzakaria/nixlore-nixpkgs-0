From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Thu, 18 Dec 2025 23:33:56 +0000
Message-ID: <454489.rc2633016691@nixpkgs.nixlore.dev>
In-Reply-To: <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2633016691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/linux.nix b/pkgs/by-name/qq/qqmusic/linux.nix
> @@ -0,0 +1,131 @@
> [...]
> +    rm -rf $out/opt/swiftshader
> +    ln -sf ${libglvnd}/lib $out/opt/swiftshader
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
> +      --argv0 "qqmusic" \
> +      --add-flags "--no-sandbox" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"

Please only add the packages here that are really needed and not everything including that are only used for auto patch elf.
