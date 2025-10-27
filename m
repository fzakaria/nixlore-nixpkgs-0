From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 27 Oct 2025 20:52:55 +0000
Message-ID: <445672.rc2467049327@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462674929@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462674929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2467049327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,65 @@
> [...]
> +          in
> +          buildPackages.writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
> +            set -euo pipefail
> +            PORT=$((5000 + $RANDOM % 5000))
> +            (>&2 echo "---> Starting interpreter on port $PORT")
> +            ${emulator} ${hostProxy} tmp $PORT &
> +            RISERV_PID="$!"
> +            trap "kill $RISERV_PID" EXIT INT QUIT TERM # Needs cleanup when building without sandbox

In that case the process that runs with RISERV_PID has already exited - because it produced that error. So not an issue.

(also, IIUC it doesn't matter *why* the script ends - the EXIT trap has it all)
