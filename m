From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxwidgets_3_2, wxwidgets_3_3, fltk_1_3: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 21:46:03 +0000
Message-ID: <598341.rc4819018698@nixpkgs.nixlore.dev>
In-Reply-To: <598341.patch.31b281111a8c@nixpkgs.nixlore.dev>
References: <598341@nixpkgs.nixlore.dev> <598341.patch.31b281111a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598341#discussion_r4819018698
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
> @@ -85,7 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isLinux [
>        fontconfig
> -    ];
> +    ]
> +    # Shebang of fltk-config
> +    ++ [ bashNonInteractive ];

`fltk-config` would be executed on the build platform, so this needs to be in nativeBuildInputs
