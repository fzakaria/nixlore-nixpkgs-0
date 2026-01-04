From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: use easier dart-sass patch
Date: Sun, 04 Jan 2026 18:45:09 +0000
Message-ID: <475984.rc2659853565@nixpkgs.nixlore.dev>
In-Reply-To: <475984.rc2659760656@nixpkgs.nixlore.dev>
References: <475984@nixpkgs.nixlore.dev> <475984.rc2659760656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475984#discussion_r2659853565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -131,12 +132,7 @@ buildNpmPackage' rec {
> [...]
>      # force our dart-sass executable
> -    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> -      --replace-fail "dart-sass/src/sass.snapshot" "dart-sass/src/sass.snapshot.disabled"
> -
> -    for f in $(find node_modules/ -name sass -type f -executable); do
> -      ln -sf ${lib.getExe dart-sass} $f
> -    done
> +    echo "export const compilerCommand = ['dart-sass'];" > node_modules/sass-embedded/dist/lib/src/compiler-path.js

The left open tab didn't get updated with this 😅

If the file moves, the build should just fail. Also in my observation if anything goes wrong here, the login UI will not be shown when opening the program. I think we should just risk it for now and see how it goes over the next updates and if it breaks often, we need to think about something else
