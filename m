From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 22:06:57 +0000
Message-ID: <445672.rc2427407511@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2426288417@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2426288417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2427407511
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -282,6 +285,55 @@ let
> [...]
> +            PORT=$((5000 + $RANDOM % 5000))
> +            (>&2 echo "---> Starting interpreter on port $PORT")
> +            ${emulator.path} ${hostProxy} tmp $PORT &
> +            (>&2 echo "---| interpreter should have started on $PORT")
> +            RISERV_PID="$!"
> +            ${buildProxy} $@ 127.0.0.1 "$PORT"
> +            (>&2 echo "---> killing interpreter...")
> +            kill $RISERV_PID

Surprisingly, everything works just fine ~with~ without the `kill` . 
I was keeping an eye on things with `watch "ps -e | grep qemu"` during a build and the `qemu-aarch64` entries were removed by themselves.
I'm in favor of adding `trap "kill $RISERV_PID" EXIT INT QUIT TERM` or so but see no way to test I did it right
