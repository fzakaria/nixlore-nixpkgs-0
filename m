From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Sat, 11 Jul 2026 20:12:27 +0000
Message-ID: <540070.rc3564954341@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562497588@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3564954341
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

I added the link in a comment. Thanks for finding the reference!

On `npmBuildHook`: it's `npmRoot` unaware as far as I can tell, and bazarr doesn't use npm workspaces (so there's no `package.json` for `npmBuildHook` to read either). I'm not seeing any way to get `npmBuildHook` to `cd` into `frontend/`, so I just followed `navidrome` and `slskd` and manually `pushd` into `frontend/`.

We definitely could move the `substituteInPlace` earlier in the build process too, but I feel like it's clearer placing it right before the `npm run build` step that it's patching. I can move it if you disagree though.
