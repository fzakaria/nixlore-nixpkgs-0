From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 23 Oct 2025 09:08:48 +0000
Message-ID: <445672.rc2454444091@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2454444091
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -205,10 +274,15 @@ in
>    # of `meta.pkgConfigModules`. This option defaults to false for now, since
>    # this metadata is far from complete in nixpkgs.
>    __onlyPropagateKnownPkgConfigModules ? false,
> +
> +  externalInterpreterTemplateHaskell ? isCross && crossSupport.canProxyTH pname,

Boolean options mostly have either `enableXXX` or `doYYY` / `dontZZZ` patterns.

Let's use:

```suggestion
  enableExternalInterpreter ? isCross && crossSupport.canProxyTH pname,
```

I don't think we need to specify TH here, because there is only one external interpreter, right?
