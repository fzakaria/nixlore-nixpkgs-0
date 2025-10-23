From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 23 Oct 2025 09:13:23 +0000
Message-ID: <445672.rc2454455600@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2454455600
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,81 @@
> [...]
> +
> +    hasBuiltinTH = stdenv.hostPlatform.isGhcjs;
> +
> +    canProxyTH =
> +      pname:
> +      lib.versionAtLeast ghc.version "9.6"
> +      && stdenv.hostPlatform.emulatorAvailable buildPackages
> +      && !(crossSupport.iservProxyDependency pname);

We're inside the `crossSupport = rec`, so:


```suggestion
      && !(iservProxyDependency pname);
```
