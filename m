From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solidation and consensus about `BuildNimSBOM` builder.
Date: Wed, 18 Mar 2026 21:04:09 +0000
Message-ID: <498870.c4085567719@nixpkgs.nixlore.dev>
In-Reply-To: <498870@nixpkgs.nixlore.dev>
References: <498870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498870#issuecomment-4085567719
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge the only instance `buildNimSbom` being used in nixpkgs is by the `nim_lk` derivation itself and I think the only one using it out of tree is also ehmry (who added it).

> My thoughts are to in the nim builder like lockFile which accepts a lock.json and we could just create a fetcher or a helper that converts it to a lock.json from a SBOM.

This feels like an odd solution because the only way you would get to the `sbom.json` used by `buildNimSbom` is by using `nim_lk` which could just as easily spit out a `buildNimPackage` compatible `lock.json`. 

I'd just leave `buildNimSbom` as is, as the maintenance burden is low (no one actually uses it and there are no outstanding issues with it I'm aware of)
