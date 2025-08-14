From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 14 Aug 2025 16:50:45 +0000
Message-ID: <432957.r3121303599@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#pullrequestreview-3121303599
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My sense is that the rebuilds come about because of the switch from `runCommand` to `stdenvNoCC.mkDerivation`. Is that right?

The order of the merge operations (derivationArgs first, then applying the functions arguments) gives me some heartburn. It's always odd to have something set in derivationArgs which then doesn't take effect. It's sort of a bug factory. The other way is also perilous however, as certain derivationArgs are actually invalid for this build helper.

My preferred way to handle this is to use something like intersectAttrs to forbid a few things in derivationAttrs that would malform the resulting derivation. See `replaceVarsWith` for an example of that. Thanks to @wolfgangwalther for the pattern.
