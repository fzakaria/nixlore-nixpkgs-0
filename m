From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Mon, 22 Jun 2026 11:43:25 +0000
Message-ID: <532065.c4767886240@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#issuecomment-4767886240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cudaPackages.backendStdenv.hasJetsonCudaCapability`

All of the custom `has*` and `is*` attributes under `backendStdenv` are private, sorry the naming hadn't communicated that properly. Cf... maybe https://github.com/NixOS/nixpkgs/pull/456908, I don't remember if there's any commentary.

I think the de-facto public bit for "is jetson" is:
```bash
]$ nix eval -f "<nixpkgs>" --argstr system aarch64-linux --arg config '{cudaCapabilities = [ "8.7"]; }' cudaPackages.flags.isJetsonBuild
true
```
That said...

> downstream consumers that need "is this a Jetson build?" cannot read ... from the lib fixpoint without infinite recursion

...still sounds like a regression

> Commit 2: adds stable public API to _cuda.lib for out-of-tree consumers, alongside _cuda.db.jetsonArchNames

Heads-up: none of `_cuda` is public, quite all of it subject to change including in backports!
