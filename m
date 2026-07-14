From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Tue, 14 Jul 2026 13:32:21 +0000
Message-ID: <540070.rc3579392171@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562497588@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3579392171
X-GitHub-Login: pbsds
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

from the linked thread i gather that this unconditional patch might break pure-js mode? is that relevant?
