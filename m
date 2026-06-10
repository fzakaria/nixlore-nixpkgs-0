From: "Sajith15" <Sajith15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sd: remove xtask build tool from package output
Date: Wed, 10 Jun 2026 13:23:08 +0000
Message-ID: <530358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530358
X-GitHub-Login: Sajith15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The `sd` crate is a Cargo workspace with three members: `sd` (library), `sd-cli` (binary), and `xtask` (internal build task runner). When `buildRustPackage` builds the whole workspace, the `xtask` binary ends up installed in `$out/bin`, but it serves no purpose for end users.

This removes `xtask` from the installed output by deleting it in `postInstall`.

Fixes #512682

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530358
base-commit: 04e50ee2f673c69b3968286b6aae4ce3c28e6294
