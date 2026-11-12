From: "tfausak" <tfausak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cabal-gild: add top-level attribute, add tfausak as maintainer
Date: Thu, 12 Nov 2026 18:08:26 +0000
Message-ID: <579257.c6831880562@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257#issuecomment-6831880562
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to include the overrides or leave them out. I really don't care. It's a bit annoying to go back and forth like this. 

> using overrideAttrs makes later overrideCabal revert those changes

I am not a Nix person, but Claude tested `overrideCabal` and it seemed to work as expected:

```
haskell.lib.compose.overrideCabal (o: { doCheck = false; }) cabal-gild
# => strictDeps = true, __structuredAttrs = true, doCheck = false
```

Very possible that I'm missing something or misunderstood though.
