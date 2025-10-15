From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite-xl: fix SDL3 dependency linking
Date: Wed, 15 Oct 2025 15:56:28 +0000
Message-ID: <452287.rc2433139403@nixpkgs.nixlore.dev>
In-Reply-To: <452287.patch.eba774055734@nixpkgs.nixlore.dev>
References: <452287@nixpkgs.nixlore.dev> <452287.patch.eba774055734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452287#discussion_r2433139403
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
> @@ -39,6 +39,12 @@ stdenv.mkDerivation {
>      sdl3
>    ];
>  
> +  # Fix SDL3 static linking issue
> +  postPatch = ''
> +    substituteInPlace src/meson.build \
> +      --replace "dependency('sdl3', static: true)" "dependency('sdl3', static: false)"

It should be substituted with something like `--replace-warn` or `--replace-fail`. Otherwise LGTM
