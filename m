From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Sun, 09 Nov 2025 19:24:59 +0000
Message-ID: <457313.c3508721465@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3508721465
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I prefer making all configurations go through the `overrideAttrs`-related interface and reserving the `override`-related interface for `callPackage` purposes.
> 
> Rightly or wrongly, callPackage args are commonly used to configure high-level aspects of packages, like `{ withFoo ? true, `withBar ? false, enableXyz ? true, }:`.
> 
> I don't want to block a PR for continuing to use a pattern that is prevalent throughout nixpkgs. AFAIK there's been no discussion, guidance, or documentation around discouraging this pattern either?

I agree. Enforcement should be based on consensus.

Still, `pkgs.config` seems to be more common when it comes to global defaults, and might even be easier to implement (no extra `let preferLocalBuildDefault = preferLocalBuild; in`).
