From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Tue, 23 Sep 2025 01:38:45 +0000
Message-ID: <443639.rc2370791531@nixpkgs.nixlore.dev>
In-Reply-To: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev> <443639.patch.639cede29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#discussion_r2370791531
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    cp -r node_modules $out/lib/
> +    cp -r dist/* $out/lib/

Don't put app resource files directly under `$out/lib` because it can easily cause conflict with other packages. The default installation location of `npmInstallHook` is okay. You can put the `makeWrapper` command in `postInstall` and delete `installPhase` here (unless too many unnecessary files are installed, in which case you can either keep you `installPhase` or patch `package.json`).
