From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.5.0 -> 2.6.0
Date: Wed, 02 Sep 2026 09:02:33 +0000
Message-ID: <558648.rc3912458530@nixpkgs.nixlore.dev>
In-Reply-To: <558648.patch.af7a99386b78@nixpkgs.nixlore.dev>
References: <558648@nixpkgs.nixlore.dev> <558648.patch.af7a99386b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558648#discussion_r3912458530
X-GitHub-Login: niklaskorz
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

nit: missing pre and post check hook (but they did so before anyway)
