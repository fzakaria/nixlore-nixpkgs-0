From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Mon, 05 Jan 2026 03:43:10 +0000
Message-ID: <477007.c3708838961@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-3708838961
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are `excludeDrvArgNames` following this rule

Could you elaborate?

> I am absolutely unable to read the pr you pointed to, it is way above my understanding of nixpkgs 😅

The `finalAttrs` is provided by `stdenv.mkDerivation`. According to `pkgs/stdenv/generic/make-derivation.nix`, it could be thought of as "the final state of the arguments passing `stdenv.mkDerivation`" plus two extra attributes `overrideAttrs` and `finalPackage`.

`excludeDrvArgNames` is to avoid passing the named arguments to `constructDrv` *automatically* when specified by the user.
