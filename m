From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 14 Oct 2025 09:39:43 +0000
Message-ID: <445672.rc2428538189@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2428538189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -67,7 +134,7 @@ in
>    buildFlags ? [ ],
>    haddockFlags ? [ ],
>    description ? null,
> -  doCheck ? !isCross,
> +  doCheck ? isCross -> crossSupport.canCheck pname,

We can't enable the check phase by default for cross in this PR, because this likely causes a lot of breakage and requires a lot of testing, possibly a separate job set or so.

See also #342094, which is related.

I think we should split everything that is related to actually enabling tests for cross by default in a separate PR and only do the infrastructure here.
