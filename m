From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 21:34:44 +0000
Message-ID: <454333.rc3306996220@nixpkgs.nixlore.dev>
In-Reply-To: <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3306996220
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
> @@ -60,5 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [ qyliss ];
>      license = lib.licenses.mit;
>      platforms = lib.platforms.unix;
> +    identifiers.purlParts = {
> +      type = "github";
> +      spec = "rpm-software-management/popt@popt-${finalAttrs.version}-release";
> +    };

Compare:

```
nix-repl> :p popt.src.meta.identifiers.purls
[ ]

nix-repl> :p popt.meta.identifiers.purls     
[ "pkg:github/rpm-software-management/popt@popt-1.19-release" ]
```

and

```
nix-repl> :p hub.src.meta.identifiers.purls
[ "pkg:github/github/hub@38bcd4ae469e5f53f01901340b715c7658ab417a" ]

nix-repl> :p hub.meta.identifiers.purls       
[ ]
```

Why is the `purl` on the package here rather than on the `src`?

Since the PURL spec seems to be missing an important detail: whether or not the identity is about the “logical” package, or the provenance of the source file, there's some interpretation that needs to be done...

My current head-canon, especially since there is `pkg:deb/*` and other misc. provenances, is that PURLs are supposed to represent the *provenance* of an artifact, rather than what "logical" package something is. And that would seem to align with your implementation on fetchers.

Though in this particular instance, the `src` ends-up with no PURL, and the package itself is getting a PURL. 

And, I'm not even sure it would be a "valid" PURL. A PURL for a derivation might really should probably be a `pkg:nix/drv@...` or something or other representing the provenance in a faithful-enough manner. No?
