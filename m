From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora-ui-default: deprecate phases
Date: Tue, 12 Aug 2025 21:11:56 +0000
Message-ID: <433193.r3112858751@nixpkgs.nixlore.dev>
In-Reply-To: <433193@nixpkgs.nixlore.dev>
References: <433193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433193#pullrequestreview-3112858751
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I have also quickly tested that this package still works with this patch. The derivation output also seems to be the same.

> ```diff
> -  installPhase = ''
> +  buildCommand = ''
> ```
I usually just override `buildPhase` and occasionally declare `runHook preBuild` and `runHook postBuild` instead of using `buildCommand`. Do you know what the idiomatic pattern is for overriding `buildPhase` and what should be done for other phases, like `installPhase`? Nixpkgs seems to overwhelmingly use `buildPhase` instead of `buildCommand`:
```console
$ git checkout --quiet e7a02c9b38772930c15fb3587af6329afbf569a8 # 2025-08-12
$ rg '\<buildPhase =' | wc --lines
1272
$ rg '\<buildCommand =' | wc --lines
258
```

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
