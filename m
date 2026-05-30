From: "pjz" <pjz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentelemetry-collector: add preBuild check to catch stale sourceHash
Date: Sat, 30 May 2026 03:47:27 +0000
Message-ID: <525828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525828
X-GitHub-Login: pjz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

When the `opentelemetry-collector-builder` version is bumped, the `sourceHash` and `vendorHash` values in `releases.nix` must also be updated. If they aren't, nix's content-addressed store silently serves cached outputs from an older version, producing binaries that report the wrong version at runtime. This happened on the `nixos-unstable` branch where binaries reported `v0.124.0` despite the package declaring `v0.144.0`.

## Changes

Add a `preBuild` check in `mkDistribution` that verifies every direct dependency listed in the upstream releases `manifest.yaml` appears at the expected version in the generated `go.mod`. If `sourceHash` is stale, the cached source will have old dependency versions and the build fails with a clear error message:

```
ERROR: otelcol-contrib: missing 'go.opentelemetry.io/collector/extension/zpagesextension v0.151.0' in go.mod; sourceHash is likely stale. Set sourceHash = "" and rebuild.
```

## Testing

- `nix build .#opentelemetry-collector-contrib` succeeds on master (hashes are correct)
- `otelcol-contrib --version` reports `0.151.0`
- Reverting to a stale `sourceHash` triggers the check with a clear error
- Built and tested on `x86_64-linux`

## Disclosures

This fix and PR done at my behest by Claude Code - I'm way too much of a nixos noob to have figured out the root cause of the problem I encountered (the out of date deps mentioned in the unstable branch), much less find the place to fix it.  That said, I *did* insist on figuring out a way to keep it from happening again, which is what this PR is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525828
base-commit: 378927e5268efd046eed2aa024095e5ff05f7c7e
