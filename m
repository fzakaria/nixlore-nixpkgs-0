From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Mon, 07 Dec 2026 01:22:59 +0000
Message-ID: <596902.c7468819117@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#issuecomment-7468819117
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
Updated so we always use a rustup-style toolchain (kaniRustToolchain, built from nixpkgs' rustc by default). Removed versionInfo, since regular overrideAttrs is not too verbose, and dropped the nightly patch check (nightly users set patches = [ ]).

This retains the ability to use nightly without any explicit nightly conditionals.

I was thinking we should ensure that overriding the rust toolchain or kani source always forced the user to update the other, but you're right `overrideAttrs` is not too verbose and cargoHash is already checked for staleness.
