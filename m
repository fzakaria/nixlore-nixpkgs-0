From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.5.0 -> 2.6.0
Date: Sun, 06 Sep 2026 16:27:07 +0000
Message-ID: <558648.rc3944561898@nixpkgs.nixlore.dev>
In-Reply-To: <558648.rc3912458530@nixpkgs.nixlore.dev>
References: <558648@nixpkgs.nixlore.dev> <558648.rc3912458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558648#discussion_r3944561898
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # Force sass-embedded to use our dart-sass instead of bundled binaries.
> +    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> +      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
> +    pnpm run build
> +  '';
> +
> +  checkPhase = ''
> +    pnpm run test:unit --run

a number of phases across both packages were. fixed.
