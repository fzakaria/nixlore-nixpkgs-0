From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "cargo-vendor-dir" builds on remote builder causing bad performance
Date: Fri, 16 Jan 2026 13:54:57 +0000
Message-ID: <480101.c3760127498@nixpkgs.nixlore.dev>
In-Reply-To: <480101@nixpkgs.nixlore.dev>
References: <480101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480101#issuecomment-3760127498
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2a79c09fae7ea67b38821bb652e509fa35236ec3/pkgs/build-support/rust/import-cargo-lock.nix#L163-L169

https://github.com/NixOS/nixpkgs/blob/2a79c09fae7ea67b38821bb652e509fa35236ec3/pkgs/build-support/rust/import-cargo-lock.nix#L263-L276

In `mkCrate` and `vendorDir` functions, `runCommand` is used instead of the local version `runCommandLocal`. `runCommandLocal` prefers to run the derivation locally.

I'm not familiar with the Rust infra in nixpkgs, but I think switching to `runCommandLocal` would suffice.
