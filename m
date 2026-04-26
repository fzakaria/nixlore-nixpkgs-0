From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 20:29:26 +0000
Message-ID: <513729.rc3144113204@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144073942@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144073942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144113204
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -813,16 +813,6 @@ let
> [...]
> -      attrs ? outputHash
> -      -> (
> -        let
> -          algo = attrs.outputHashAlgo or (head (splitString "-" attrs.outputHash));
> -        in
> -        if algo == "md5" then throw "Rejected insecure ${algo} hash '${attrs.outputHash}'" else true
> -      );
> -

From my logic tracing, it should always be redundant. The chain of eval is:

- `mkDerivation` calls `makeDerivationExtensible`
- `makeDerivationExtensible` calls `mkDerivationSimple`
- ``mkDerivationSimple`` calls `makeDerivationArgument`
- both `mkDerivationSimple` _and_ `makeDerivationArgument` both make the same assertion. They're also both only used once

To be ultra-careful, I'm going to amend the commit, to instead keep the higher-up one (from `mkDerivationSimple`) instead of the lower-down one (from `makeDerivationArgument`). This makes me a little more comfortable that we're not making any behavior changes.
