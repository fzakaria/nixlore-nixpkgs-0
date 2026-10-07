From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.useWildLinker: make use of `-fuse-ld`
Date: Wed, 07 Oct 2026 22:31:29 +0000
Message-ID: <571490.r5449219245@nixpkgs.nixlore.dev>
In-Reply-To: <571490@nixpkgs.nixlore.dev>
References: <571490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571490#pullrequestreview-5449219245
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `-fuse-ld=wild` change makes sense and matches useMoldLinker.

On the "perhaps a separate issue" question, IMO, it is an issue. Here's what I traced:

1. The cargo hooks get `setEnv` from the global `pkgs.rust.envVars`.
2. That in turn sets `CARGO_TARGET_<triple>_LINKER` and `CC_<triple>` to the default stdenv's cc-wrapper, and the env var overrides the linker that `makeRustPlatform { stdenv = ...; }` writes into the cargo config.

With this PR, Rust still links through the default cc-wrapper. It only reaches wild because that wrapper also reads `NIX_CFLAGS_LINK`=`-fuse-ld=wild` and finds `ld.wild` on PATH.

A follow-up could build the hooks' envVars from the stdenv passed to makeRustPlatform.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
