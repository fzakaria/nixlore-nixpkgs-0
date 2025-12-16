From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Tue, 16 Dec 2025 13:50:05 +0000
Message-ID: <470887.rc2623361939@nixpkgs.nixlore.dev>
In-Reply-To: <470887.rc2623354759@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.rc2623354759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2623361939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    runHook preBuild
> +
> +    mkdir -p build
> +    meson setup build --prefix=$out
> +    meson compile -C build
> +
> +    runHook postBuild
> +  '';

The reason you had to use this is you used `python3Packages.meson` instead of `meson` which doesn't contain setup hooks.
