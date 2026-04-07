From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Tue, 07 Apr 2026 14:49:42 +0000
Message-ID: <492142.c4199875528@nixpkgs.nixlore.dev>
In-Reply-To: <492142@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#issuecomment-4199875528
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost certainly related to https://github.com/rocq-community/coq-nix-toolbox/blob/77b185941e037f5afd21dee4713b8d1be1d67aa9/default.nix#L106 

My "fix" doesn't work because that repo seems to override whatever comes out of nixpkgs, not the other way around?

I'm not sure that line makes sense anyway? Using `optionalString (condition) ""` is just always `""`, no?
I assume it's meant to leave the variable alone if `do-nothing`? Then `optionalAttrs` would be better instead.

For forward compatibility it should blank either `COQBIN` or `env.COQBIN`, whichever exists.
