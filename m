From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Tue, 14 Jul 2026 23:37:54 +0000
Message-ID: <540070.rc3583354706@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562497588@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3583354706
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
> @@ -1,75 +1,110 @@
> [...]
> +    makeBinaryWrapper
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    pushd frontend
> +    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> +      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'

Good point. I not super familiar with cross-compilation, but it looks like the idiom is to simply reference `"dart-sass"` via `PATH`, since it's already in `nativeBuildInputs`. So that's what I went with instead, but feel free to correct me if I had the wrong idea.
