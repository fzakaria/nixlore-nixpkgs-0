From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 21:32:18 +0000
Message-ID: <454333.rc3306985657@nixpkgs.nixlore.dev>
In-Reply-To: <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3306985657
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -139,5 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>      platforms = lib.platforms.unix;
>      mainProgram = "jq";
> +    identifiers.purlParts = {
> +      type = "github";
> +      spec = "jqlang/jq@jq-${finalAttrs.version}";
> +    };

Is this accurate?


```
nix-repl> :p jq.src.meta.identifiers.purls  
[ ]

nix-repl> :p jq.meta.identifiers.purls     
[ "pkg:github/jqlang/jq@jq-1.8.1" ]
```

Since the PURL spec seems to be missing an important detail: whether or not the identity is about the “logical” package, or the provenance of the source file, there's some interpretation that needs to be done...

My current head-canon, especially since there is `pkg:deb/*` and other misc. provenances, is that PURLs are supposed to represent the *provenance* of an artifact, rather than what "logical" package something is. And that would seem to align with your implementation on fetchers.

(See the comment for `popt` about `src.meta` vs. `meta`)

So, in this case I'm more interested in the `pkg:github` PURL usage.

This is, as far as I understand, ***not a GitHub type PURL***.

This is a `generic` fetch of a tarball that was created via CI and *coincidentally* uploaded to GitHub.

See these steps:

 - https://github.com/jqlang/jq/blob/4467af7068b1bcd7f882defff6e7ea674c5357f4/.github/workflows/ci.yml#L270-L287

This is creating an archive that differs from the commit's contents.
