From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.customisation: add `getFinalPassthruWith` for unified missing `finalAttrs.passthru.<attr>` handling
Date: Thu, 09 Oct 2025 11:09:32 +0000
Message-ID: <446760.c3385357270@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760#issuecomment-3385357270
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not looked at this our thought about this in-depth, but my gut tells me this is overly specific to be put in `lib`.

This is a very valid point. this function is tightly coupled to the `stdenv.mkDerivation` interface, and downstream projects using the Nixpkgs library does not necesarily use `stdenv.mkDerivation`. (It's different from `lib.extendMkDerivation`; the latter is essentially `lib.extends` with argument exclusion.)

Should we move it under `stdenv`?

Still, considering the existence of `lib.meta` and `lib.meta.setPrio`, how independent of Nixpkgs library from `pkgs` do we expect?
