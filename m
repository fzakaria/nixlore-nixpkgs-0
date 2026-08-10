From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 15:26:20 +0000
Message-ID: <550774.r4898256937@nixpkgs.nixlore.dev>
In-Reply-To: <550774@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#pullrequestreview-4898256937
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI It is possible to use GHA to test a PR on macOS: https://github.com/Defelo/nixpkgs-review-gha#setup


> Or maybe to ensure maximal compatibility with anything on Pypi?

Yeah, could be that

> So I guess the question becomes on of two options:
> 
>     1. We use your solution here. This ensures it correct with what prime-agent may expect but I am worried prone to brittleness, if they change bootstrap.ts.
> 
>     2. Use your idea with nodejs and just pin to python3?

With 2, we would need to replace the required version with `${python3.version}` here

https://github.com/PrimeIntellect-ai/prime-agent/blob/be9e2fa0714e7cd1c6bd9bdb1b554d2cc6550387/packages/coding-agent/src/core/kernel/bootstrap.ts#L15

Otherwise these commands will fail:

https://github.com/PrimeIntellect-ai/prime-agent/blob/be9e2fa0714e7cd1c6bd9bdb1b554d2cc6550387/packages/coding-agent/src/core/kernel/bootstrap.ts#L733-L734
