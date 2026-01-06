From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Tue, 06 Jan 2026 15:50:42 +0000
Message-ID: <477149.c3715229527@nixpkgs.nixlore.dev>
In-Reply-To: <477149@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#issuecomment-3715229527
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the suggestion @Sigmanificient , I'm not sure about the full list of those, so I wrote only `optional-dependencies` and `format`. When you linked [#271387 (changes)](https://github.com/NixOS/nixpkgs/pull/271387/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8bebR107-R120) I wasn't sure what is the full list of attributes.

This isn't just some args being passthru attrs instead of derivation attrs, it's also some args being entirely renamed to other attrnames. The most prominent example is renaming everything `checkPhase` related to `installCheckPhase`, mostly for historic reasons.[^1]

That is already documented under [`#testing-python-packages`](https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages), so we probably need a separate PR to consolidate the "args to `buildPythonPackage`" vs "final attrs to `mkDerivation`" difference and clarify that `finalAttrs` itself comes from the underlying `mkDerivation` call _not_ the outer `buildPythonPackage` call.

Taking a step back, I don't think it's practical to list every single attr that is or isn't accessed via passthru[^2] and every single attr that gets transformed or renamed when calling the underlying `mkDerivation`. Instead, I think the docs should focus on highlighting that there is an intermediate step and clarify with a few demonstrative examples.

[^1]:
      - https://github.com/NixOS/nixpkgs/issues/379602
      - https://github.com/NixOS/nixpkgs/pull/379637
      - https://github.com/NixOS/nixpkgs/pull/324124
      - https://github.com/NixOS/nixpkgs/pull/469804
[^2]: these kinda manually maintained exhaustive docs are a nightmare to maintain and keep in-sync with reality.
