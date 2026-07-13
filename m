From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Mon, 13 Jul 2026 17:17:18 +0000
Message-ID: <540070.rc3572694024@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562497588@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3572694024
X-GitHub-Login: diogotcorreia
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

Seems like an oversight in the tooling, sadly 😅 

Let's keep it like it is now then, I think it's fine.
