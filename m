From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 23 Nov 2025 08:53:28 +0000
Message-ID: <445672.rc2553887282@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553887282
X-GitHub-Login: sternenseemann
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

```suggestion
            hostProxy = lib.getExe' (overrides iserv-proxy.host) "iserv-proxy-interpreter";
```
