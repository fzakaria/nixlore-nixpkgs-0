From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "cargo-vendor-dir" builds on remote builder causing bad performance
Date: Wed, 14 Jan 2026 17:47:21 +0000
Message-ID: <480101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480101
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the implementation of `buildRustPackage`, cargo-vendor-dir and its closure derivations are built using runCommand trivial builder which sets `runLocal = false`.

I use remote builders and building the dependency part of packages is significantly slower due to nix having to dispatch each of the crate to a remote builder and pass the result back.

Would it be possible to set `runLocal` to true here, or have a different mechanism to prevent this performance issue? Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480101
