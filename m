From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 21:44:21 +0000
Message-ID: <454333.rc3307036700@nixpkgs.nixlore.dev>
In-Reply-To: <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.patch.8478c2384ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307036700
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -139,5 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      platforms = lib.platforms.unix;
>      mainProgram = "jq";
> +    identifiers.purlParts = {
> +      type = "github";
> +      spec = "jqlang/jq@jq-${finalAttrs.version}";
> +    };
>    };
>  })

Additional thread for `jq.meta.purl`. Let's ignore how this might not build, and focus on the implications for the PURL.

The proper tracking of *provenance* is, imo, another reason why the PURL should be on the `src` in this case:

```
nix-repl> :p (jq.overrideAttrs(_: { src = fetchurl { url = "https://github.com/jqlang/jq/releases/download/jq-1.8.0/jq-1.8.0.tar.gz"; hash = "sha256-kYEVd/kdmmGV/1DCv/7JtyyEKdwF7D6gIv2VwG0rMZw="; }; } )).meta.identifiers.purls     
[ "pkg:github/jqlang/jq@jq-1.8.1" ]
```

Sure, this is bad form to override the source without overriding the `version` accordingly, but here it's important not to confidently produce wrong output. The overriding mechanisms ***will*** be used in surprising manners, and in the case of `${...}.meta.purl`, it almost definitely will produce the wrong result at some point.

Compare this to if it had been set on `jq.meta.src`, the simple fact of overriding the `src` attribute would have made it harder to come to this result. Right?
