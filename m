From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 24 Sep 2025 14:30:22 +0000
Message-ID: <445668.c3328834974@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#issuecomment-3328834974
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There must be some mechanism that allows this to work for (something.overrideAttrs{}).override{}, which I'll try to find.

`lib.makeOverridable` specifically decorates the `overrrideAttrs` attribute (and the `overrideDerivation`attribute) to preserve its own effect. IIRC, @infinisil abstracted such functionality as the internal function `overrideResult` in the `makeOverride` implementatio in PR #67809.

A workaround is to adjust `lib.makeOverridable` and do the same for the `overrideScope`attribute, but I think it would be more sustainable to add `makeOverridableWith` or even `mkeOverridableGeneric` that allows developers to specify existing overriders.
