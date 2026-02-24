From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming of lambda arguments to `override*` functions in nixpkgs
Date: Tue, 24 Feb 2026 10:46:18 +0000
Message-ID: <491559.c3950788940@nixpkgs.nixlore.dev>
In-Reply-To: <491559@nixpkgs.nixlore.dev>
References: <491559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491559#issuecomment-3950788940
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually use `final`/`prev`, but an advantage to `finalAttrs` for the `overrideAttrs` family specifically is that `finalAttrs` refers only to the final set of *arguments* to `mkDerivation` with all overrides, and *not* refer to the final value returned by `mkDerivation` with all overrides, which is `finalAttrs.finalPackage` (and the difference can matter, see #294890). The "attrs" part of the name is a little hint in this direction.

That also doesn't apply to other `final`/`prev` arguments in e.g. Nixpkgs overlays or `lib.extend`.
