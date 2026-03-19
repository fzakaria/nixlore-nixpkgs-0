From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Thu, 19 Mar 2026 15:08:57 +0000
Message-ID: <499014.rc2960714621@nixpkgs.nixlore.dev>
In-Reply-To: <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev> <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#discussion_r2960714621
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    hash = "sha256-9CCSmEw0kIoxERhtkKhBkaAGx42kCssH7IPjTgbg9LA=";
> +  };
> +
> +  postPatch = ''
> +    rmdir 3rdparty/composable_kernel
> +    ln -sf ${rocmPackages.composable_kernel.src} 3rdparty/composable_kernel
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"flydsl==0.0.1.dev95158637"' ""

Replace with `pythonRelaxDepsHook` usage if it works for this one, otherwise nvm.
