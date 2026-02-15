From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Sun, 15 Feb 2026 12:35:19 +0000
Message-ID: <487443.rc2809213357@nixpkgs.nixlore.dev>
In-Reply-To: <487443.rc2777314892@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.rc2777314892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2809213357
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -1,199 +1,11 @@
> [...]
> -          dontBuild = true;
> -          outputHashMode = "recursive";
> -        }
> -        // hash'
> -      )
> -    )
> -  );
> +  fetchPnpmDeps = callPackage ./pnpm-fetch-deps.nix { };

> What umami is doing is not recommended and prone to future breakage regardless.

How so? If you look at basically all other fetchers, overriding inputs is the default.

There is also a use case in overriding attrs in overlays. See example below:

```nix
umami.overrideAttrs (prevAttrs: {
  version = "1.3.3.7-custom";
  src = prevAttrs.src.override {
    hash = "...";
  };

  pnpmDeps = prevAttrs.pnpmDeps.override {
    hash = "...";
  };
})
```
