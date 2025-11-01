From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Sat, 01 Nov 2025 02:59:31 +0000
Message-ID: <457313.c3475485456@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3475485456
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer making all configurations go through the `overrideAttrs`-related interface and reserving the `override`-related interface for `callPackage` purposes.

This is harder for packages, as there's little mechanisms we could use to expose the supported attributes. For build helpers, however, we have function arguments.

PR #457426 proposes a `lib.extendMkDerivatin` equivalence of `args: super.fetch { preferLocalBuild = args.preferLocalBuild or false; }` with function arguments inherited.
