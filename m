From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Tue, 25 Nov 2025 21:34:55 +0000
Message-ID: <464475.c3577678775@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3577678775
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of having conditionals here - would it be an option to just set `__structuredAttrs = true` for `fetchurl` all the time?

It will also be okay.

`fetchurl` doesn't have ellipses, and `derivationArgs` is only added recently and doesn't mean to be used by users. (Perhaps we should emphasize this.) We passes no arguments as list before.

People could override the FOD with `<pkg>.overrideAttrs`, but we don't provide backward compatibility to `<pkg>.overrideAttrs` overriding unless otherwise documented.
