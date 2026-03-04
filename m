From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-unwrapped: fix cross compile
Date: Wed, 04 Mar 2026 13:23:34 +0000
Message-ID: <496178.rc2883777778@nixpkgs.nixlore.dev>
In-Reply-To: <496178.patch.ed3af005ba04@nixpkgs.nixlore.dev>
References: <496178@nixpkgs.nixlore.dev> <496178.patch.ed3af005ba04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496178#discussion_r2883777778
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
> @@ -41,6 +41,11 @@ buildNpmPackage rec {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ giflib ];
>  
> +  # Skip rebuilding native modules during cross-compilation since they're not needed for the web app
> +  npmRebuildFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "--ignore-scripts"
> +  ];

As native modules are not needed for the web app, it seems safe to use `--ignore-scripts` in all cases, and to remove the corresponding `nativeBuildInputs` / `buildInputs`, which I believe are not actually used.
