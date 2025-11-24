From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 24 Nov 2025 21:24:34 +0000
Message-ID: <445672.rc2557765958@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2553887282@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2553887282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2557765958
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,65 @@
> [...]
> +        wrapperScript =
> +          enableProfiling:
> +          let
> +            overrides = haskellLib.overrideCabal {
> +              enableLibraryProfiling = enableProfiling;
> +              enableExecutableProfiling = enableProfiling;
> +            };
> +            hostProxy = overrides iserv-proxy.host + "/bin/iserv-proxy-interpreter";

Done
