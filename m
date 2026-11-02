From: "FelixSchausberger" <FelixSchausberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] influxdb: replace deprecated usize::max_value in libflux with usize::MAX
Date: Mon, 02 Nov 2026 09:19:02 +0000
Message-ID: <582154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582154
X-GitHub-Login: FelixSchausberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`libflux` (vendored inside `influxdb`) currently fails to build under a
current rustc release:
```
error: use of deprecated associated function `core::num::<impl usize>::max_value`
       replaced by the `MAX` associated constant on this type
  571 |                 self.clone_types = usize::max_value();
      = note: `#[deny(deprecated)]` implied by `#[deny(warnings)]`
```
The crate enables `deny(warnings, missing_docs)` by default through its
`strict` feature (`libflux/flux-core/Cargo.toml`: `default = ["strict"]`),
so the deprecation warning is a hard error, and both `libflux` and
`influxdb` (plus `nixosTests.influxdb`) fail to build.

This extends the existing `postPatch` with a `substituteInPlace` that
replaces `usize::max_value()` with the `usize::MAX` associated constant.
A repo-wide grep over the flux v0.196.1 source finds exactly one
`usize::max_value` occurrence (libflux/flux-core/src/semantic/sub.rs:571),
so the substitution is complete.

The substitution is preferred over extending the `allow(...)` list with
`deprecated` because it fixes the actual deprecation and keeps
`deny(warnings)` active for future warnings, mirroring the mechanism of
the previous fix in this same line of code:
https://github.com/NixOS/nixpkgs/pull/485941
(`allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments)`).

## Things done

- Patch statically verified against the exact flux v0.196.1 source
  (single call site); no local build was attempted before review — CI/ofborg
  validation pending.
- Added a release note: no

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582154
base-commit: 3fc50cee8f35b1bdb1e8915d69cfeb046232b3b5
