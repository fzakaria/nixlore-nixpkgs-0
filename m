From: "jmmaloney4" <jmmaloney4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rke2: BoringCrypto ldflag mismatch causes fatal startup error
Date: Thu, 30 Apr 2026 17:12:59 +0000
Message-ID: <515110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515110
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`rke2` built from nixpkgs fails immediately on startup with:

```
Failed to validate golang version: incorrect golang build version -
kubernetes v1.34.5 should be built with go1.26.1, runtime version is go1.26.1-X:boringcrypto
```

The rke2-agent/rke2-server service enters a crash loop and never becomes ready.

## Root Cause

`builder.nix` sets both:
- `env.GOEXPERIMENT = "boringcrypto"` (line ~73)
- ldflag `-X .../pkg/version.UpstreamGolang=go${go.version}` (line ~91)

When `GOEXPERIMENT=boringcrypto` is set, `runtime.Version()` returns `go1.26.1-X:boringcrypto` instead of `go1.26.1`. But the ldflag is set to plain `go1.26.1`.

At startup, k3s's `ValidateGolang()` ([source](https://github.com/k3s-io/k3s/blob/master/pkg/cli/cmds/golang.go)) does an exact string comparison between the ldflag value and `runtime.Version()`, which fails:

```go
if v, _, _ := strings.Cut(runtime.Version(), " "); version.UpstreamGolang != v {
    return fmt.Errorf("incorrect golang build version ...")
}
```

This affects all current rke2 versions in nixpkgs (1_33, 1_34, 1_35).

## Fix

The ldflag should include the BoringCrypto suffix to match what `runtime.Version()` reports:

```nix
# In the ldflags list, change:
"-X ${K3S_PKG}/pkg/version.UpstreamGolang=go${go.version}"
# To:
"-X ${K3S_PKG}/pkg/version.UpstreamGolang=go${go.version}-X:boringcrypto"
```

Since `GOEXPERIMENT=boringcrypto` is always set in the derivation (and the install check even verifies BoringCrypto symbols are present), this suffix should always be appended.

## Affected Versions

Reproduced with `rke2` 1.34.5 on NixOS 26.05 (unstable). Any Go version where `GOEXPERIMENT=boringcrypto` alters `runtime.Version()` output is affected — this is the case for Go 1.26.x.

## Metadata

- `nixpkgs` revision: 7176fd715aac5d29e5bbd8d789be371a278146be (nixos-unstable)
- rke2 version: 1.34.5
- Go version: 1.26.1
- Host: x86_64-linux (NixOS)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515110
