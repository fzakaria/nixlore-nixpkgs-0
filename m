From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:54:27 +0000
Message-ID: <445672.rc2461957769@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454466236@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461957769
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,81 @@
> [...]
> +            hostProxy = overrides iserv-proxy.host + "/bin/iserv-proxy-interpreter";
> +          in
> +          buildPackages.writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
> +            set -euo pipefail
> +            PORT=$((5000 + $RANDOM % 5000))
> +            (>&2 echo "---> Starting interpreter on port $PORT")
> +            ${emulator} ${hostProxy} tmp $PORT &
> +            (>&2 echo "---| interpreter should have started on $PORT")

Removed
