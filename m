From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Tue, 14 Jul 2026 15:38:38 +0000
Message-ID: <540070.rc3580435557@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562497588@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3580435557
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

I don't think it's relevant unless there's a reason to prefer pure-JS that I'm not aware of. This isn't a regression: the old package shipped the prebuilt web UI from the release zip, so it never ran sass in nixpkgs at all and there was no pure-JS path to lose. Also, an unpatched source build wouldn't fall back to pure-JS anyway. It hard-fails spawning the bundled Dart binary, since the JS fallback only triggers on module-not-found, not a spawn failure. Pure-JS is 2-5x slower regardless, so pointing at the native dart-sass that Nix guarantees exists is the outcome we want.
