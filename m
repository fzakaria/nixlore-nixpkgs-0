From: "jmmaloney4" <jmmaloney4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rke2: fix BoringCrypto ldflag mismatch causing fatal startup error (#515110)
Date: Thu, 30 Apr 2026 18:42:46 +0000
Message-ID: <515128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515128
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

When `GOEXPERIMENT=boringcrypto` is set (as it is in this derivation), Go's `runtime.Version()` returns `go1.26.1-X:boringcrypto` instead of `go1.26.1`. k3s's `ValidateGolang()` does an exact string match between the `UpstreamGolang` ldflag and `runtime.Version()`, causing rke2 to fatal immediately on startup:

```
Failed to validate golang version: incorrect golang build version -
kubernetes v1.34.5 should be built with go1.26.1, runtime version is go1.26.1-X:boringcrypto
```

See https://github.com/k3s-io/k3s/blob/master/pkg/cli/cmds/golang.go for the validation logic.

## Changes

- Append `-X:boringcrypto` to the `UpstreamGolang` ldflag in `builder.nix` to match `runtime.Version()` output when built with BoringCrypto.

Fixes #515110.

---

Add a :+1: reaction to [pull requests you find important](https://github.com/NixOS/nixpkgs/issues/515110).

The Nixpkgs maintainers manually maintain their PRs based on the updates they receive from the bot, so it is not necessary to ping them repeatedly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515128
base-commit: d67f00f7ea162a626f9274978cc135cd3c067598
