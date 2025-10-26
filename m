From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 05:12:02 +0000
Message-ID: <455637.c3448023643@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3448023643
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @ShamrockLee – perhaps using `lib.extendMkDerivation` here would be more suitable?
> 
> Edit: whoops, Philip beat me to it.

I believe because `fetchFromGitHub` dynamically chooses to base itself on `fetchzip` or `fetchgit` depending on the args it takes, it makes it infeasible to use `lib.extendMkDerivation` here, since `lib.extendMkDerivation` requires a *single* static base builder.

@ShamrockLee actually covered precisely this here:
https://github.com/NixOS/nixpkgs/pull/294329#issuecomment-2957106060

I think we'd have to modify both `fetchzip` AND `fetchgit` to use `lib.extendMkDerivation` which would be a much larger refactor than this, which is just a fix for attr preservation in existing builders.
