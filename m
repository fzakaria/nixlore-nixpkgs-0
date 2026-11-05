From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:48:32 +0000
Message-ID: <583190.rc4486474431@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486201001@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486201001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486474431
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  ++ lib.optionals (withBasisImageConverter || withBasisImporter) [
> +    "-DBASIS_UNIVERSAL_DIR=${basis-universal-src}"
> +    "-DKTX2_ZSTANDARD=ON"
> +  ];
> +
> +  preCheck = ''
> +    # Point Corrade to the built plugins in the build directory
> +    export CORRADE_PLUGIN_PATH="$buildDir/lib/magnum"

That's because it does not exist. Leftover from my early silly trials that I forgot to remove.
