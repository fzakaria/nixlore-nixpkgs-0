From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Mon, 22 Jun 2026 08:14:01 +0000
Message-ID: <533880.rc3450701202@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3450024055@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3450024055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3450701202
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    qt6.qtsvg
> +  ];
> +  nativeBuildInputs = [
> +    qt6.wrapQtAppsHook
> +    qt6.qtbase
> +    imagemagick
> +    cacert
> +    gitMinimal

Actually I think in my initial version I misunderstood the meaning of `nativeBuildInputs` and `buildInputs`. `nativeBuildInputs` should only be tools and libraries that are required for building also when e.g. cross-compiling. `buildInputs` should contain the runtime requirements so in this case `qt6.qtbase`, `qt6.qtsvg` and `gitMinimal`.

`cacert` is a test runtime requirement only, so it should go to `checkInputs`.
