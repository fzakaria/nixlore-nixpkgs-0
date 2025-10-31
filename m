From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 31 Oct 2025 16:29:49 +0000
Message-ID: <452275.c3473881096@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3473881096
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm +0 (slightly past neutral) on having one-derivation-per-grammar but not super set on it

Actually you get one derivation per grammar in both cases, the difference is in the derivation which puts all the grammars together (namely `grammarsFarm`)
- with `buildEnv` you link all the grammars so the `grammarsFarm` derivation has a very small output but when nix substitutes it it has to fetch hundreds of paths (one for each grammar, they are in its runtime closure)
- with `runCommand` (using `cp` as I did and not `ln`) instead `grammarsFarm` itself is quite big because it contains all the grammars but when nix substitutes it it will fetch only one path because the various grammars derivations aren't in its runtime closure

I've also don't have very strong opinions, from one hand `buildEnv` looks more idiomatic obviously but at the same time using `runCommand` is trivial. 

In both cases the total downloaded bytes is similar if we assume a populated https://cache.nixos.org. What is different is the number of derivations in the runtime closure which has hundreds of derivations less using `runCommand`. The build closure instead is bigger because each grammar is contained both in its derivation and in the `grammarsFarm` derivation, but again, you are never going to download the single grammars derivations because you are hitting https://cache.nixos.org

If it helps this being merged I can just use `buildEnv`. Also I may be missing something on how nix substitutes derivations, so since I'm quite interested into this topic in general I may open a thread on Discourse and ask there what is better to do in these cases.
