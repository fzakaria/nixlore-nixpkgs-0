From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 22:03:56 +0000
Message-ID: <445672.rc2427404261@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2426291140@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2426291140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2427404261
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -282,6 +285,55 @@ let
> [...]
> +          in
> +          buildPackages.writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
> +            set -euo pipefail
> +            PORT=$((5000 + $RANDOM % 5000))
> +            (>&2 echo "---> Starting interpreter on port $PORT")
> +            ${emulator.path} ${hostProxy} tmp $PORT &
> +            (>&2 echo "---| interpreter should have started on $PORT")
> +            RISERV_PID="$!"

Good point, I ran some tests and looks like the subshell line doesn't affect this unless ran with `(my-cmd) &`.
That is, even `(my-cmd &)` doesn't touch the `$!` of the parent shell

Still, I'm moving this line up to avoid needless confusion and reliance on bash quirks
