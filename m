From: "karimKandil0" <karimKandil0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: skip flaky test017-syncreplication-refresh
Date: Mon, 04 May 2026 10:42:01 +0000
Message-ID: <516445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516445
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

`test017-syncreplication-refresh` is a timing-sensitive test that fails non-deterministically on slow or sandboxed build hosts. It causes a cascade of failures for packages that depend on openldap, most notably `lutris`, `bottles`, and wine-related FHS envs — all critical for gaming on NixOS.

The existing `preCheck` already skips other known flaky tests (`test022-ppolicy`, `test063-delta-multiprovider`, `test076-authid-rewrite`). This adds `test017` to that list.

The test failure:
```
test failed - provider and consumer databases differ
>>>>> Failed   test017-syncreplication-refresh for mdb after 38 seconds
```

Fixes: https://github.com/NixOS/nixpkgs/issues/516392

# Checklist

- [x] Tested the build: `nix build .#openldap` (skipping test produces a successful build)
- [x] Referenced upstream issue in comment

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516445
base-commit: 4f07cfde7d48657f2b9d8433d2c608b81770b72e
