From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.useWildLinker: make use of `-fuse-ld`
Date: Thu, 08 Oct 2026 00:08:11 +0000
Message-ID: <571490.c6049381645@nixpkgs.nixlore.dev>
In-Reply-To: <571490@nixpkgs.nixlore.dev>
References: <571490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571490#issuecomment-6049381645
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the "perhaps a separate issue" question, IMO, it is an issue. Here's what I traced:
>
> 1. The cargo hooks get `setEnv` from the global `pkgs.rust.envVars`.
> 2. That in turn sets `CARGO_TARGET_<triple>_LINKER` and `CC_<triple>` to the default stdenv's cc-wrapper, and the env var overrides the linker that `makeRustPlatform { stdenv = ...; }` writes into the cargo config.

This was also a problem for Darwin back when changing the SDK required changing the stdenv. Rust was one of the motivating reasons for the way the SDK works today. I tried making it so you could override the `stdenv` in `makeRustPlatform`, but I ran into complications with the way it set up cross-compilation IIRC.
