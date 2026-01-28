From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Wed, 28 Jan 2026 17:18:16 +0000
Message-ID: <445672.rc2737688152@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2553888243@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2553888243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2737688152
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,65 @@
> [...]
> +              enableLibraryProfiling = enableProfiling;
> +              enableExecutableProfiling = enableProfiling;
> +            };
> +            hostProxy = overrides iserv-proxy.host + "/bin/iserv-proxy-interpreter";
> +          in
> +          buildPackages.writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
> +            set -euo pipefail
> +            PORT=$((5000 + $RANDOM % 5000))

Huh might actually need to do this due to darwin sandbox getting in the way of local networking. We can't know ahead of time which packages need TH, so we'd need to override for entire sets.
