From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Wed, 10 Jun 2026 17:12:05 +0000
Message-ID: <530131.c4672567962@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4672567962
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am not sure Darwin failure, but it is okay on Linux.
> 
> That darwin python 3.13 failure is strange. Let me see if I can repro.
> 
> UPDATE: ~~Now it's failing in 3.14 with `sandbox=relaxed`. The build logs show the tests pass (or are skipped) without failures, but the build stops in the `pytestRemoveBytecode` phase. About to look at the crash logs.~~

Apparently, `nixpkgs-review` isn't even trying to build either py 3.13 or 3.14, unpredictably:

```sh
these 5 derivations will be built:
  /nix/store/axqmz7515hvw3wf4k7w931b7src6ix1v-source.drv
  /nix/store/1n5scsh1sdnaa9in22iaa7grsk78rivj-python3.13-fireworks-ai-1.2.0-alpha.71.drv
  /nix/store/48279wy47d0rdfhkcf3caz16a663wiic-source.drv
  /nix/store/bipb9a0w258djk89kqqr2iws8v01w8m0-python3.13-langchain-fireworks-1.4.2.drv
  /nix/store/q6jappqjjih0pvbajflv762sqc8jxc7w-review-shell.drv
```

It didn't even try to build 3.14. This is atop current `master` and immediately after a garbage collect, so both versions should be built.
