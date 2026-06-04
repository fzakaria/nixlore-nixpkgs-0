From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 04 Jun 2026 20:16:53 +0000
Message-ID: <521260.c4625761801@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4625761801
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann The failure in `reanimate` is due to a breaking change in `validation` between 1.1 and 1.2, which affected dependency `geojson`. So `geojson` has to update to use `validation`'s new API. 

Do you think it's good to pin `validation` to 1.1? I checked all [upstream dependencies](https://hackage.haskell.org/package/validation-1.2.2) listed on Hackage and none of them required >= 1.2. (at least on the surface, `webauthn` works with either version's API)
