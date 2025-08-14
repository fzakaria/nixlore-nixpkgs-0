From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 14 Aug 2025 17:13:24 +0000
Message-ID: <432957.c3189235280@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3189235280
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Taking a look. Is there a version of these that doesn't rebuild everything?

It might be doable by excluding some arguments, but excluding `paths` from the passing arguments makes it impossible to get its final state from `finalAttrs` and contradicts the purpose of this PR.

> My sense is that the rebuilds come about because of the switch from `runCommand` to `stdenvNoCC.mkDerivation`. Is that right?

It's not the main reason of the mass rebuild. The gap between `stdenvNoCC.mkDerivation` and `runCommand` can be bridged by prefixing `buildCommand` to `passAsFile` (which I think is a good idea and is going to implement).
