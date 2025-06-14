From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 14 Jun 2025 14:28:13 +0000
Message-ID: <331833.rc2146961776@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2146961776
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-zip/package.nix b/pkgs/by-name/va/vapoursynth-zip/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/vapoursynth
> +    mv $out/lib/libvszip.so $out/lib/vapoursynth

This is incorrect on Darwin

`mv: cannot stat '/nix/store/z9prf3igkxdfz0aknrvnd0lrz8ndwwf6-vapoursynth-zip-7/lib/libvszip.so': No such file or directory`
