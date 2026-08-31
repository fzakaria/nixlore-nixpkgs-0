From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl's curl/* User-Agent gets 403 from crates.io, breaking cargo vendor fetches
Date: Mon, 31 Aug 2026 23:30:08 +0000
Message-ID: <558620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558620
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`pkgs/build-support/fetchurl/builder.sh` sends:

```
--user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
```

crates.io returns **403** to that User-Agent, and 200 to others. Any build using `cargoLock` / `importCargoLock` therefore fails while fetching crate tarballs, on a different random crate per run depending on which request lands first.

## Reproduction

```console
$ URL=https://crates.io/api/v1/crates/serde/1.0.228/download

$ curl -sS -o /dev/null -w '%{http_code}\n' -A 'curl/8.17.0 Nixpkgs/26.05' -L "$URL"
403

$ curl -sS -o /dev/null -w '%{http_code}\n' -A 'Nix/2.95' -L "$URL"
200

$ curl -sS -o /dev/null -w '%{http_code}\n' -A '' -L "$URL"
200
```

Same result for other crates (tested `symphonia-format-mkv@0.6.0` alongside `serde@1.0.228`). `static.crates.io` serves fine with any agent; only the `api/v1/.../download` endpoint discriminates.

It flips on User-Agent alone, within the same second, from the same IP, so it is not plain rate limiting.

## What it looks like in a build

```
crate-symphonia-bundle-flac> curl: (22) The requested URL returned error: 403
error: cannot download crate-symphonia-bundle-flac-0.6.0.tar.gz from any mirror
error: Cannot build '/nix/store/...-cargo-vendor-dir.drv'.
       Reason: 1 dependency failed.
```

Often preceded by `curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)` on the first attempt, which may or may not be related.

## Important caveat

**This may be scoped to flagged IPs rather than global.** I could not find any other report of it, which is hard to square with it breaking every Nix Rust build everywhere. The machine reproducing it had made a lot of crates.io requests beforehand, and it also reproduces on GitHub Actions runners (shared IP ranges). So the mechanism is clearly User-Agent based, but the trigger may be reputation or volume. Worth confirming from a clean IP before treating it as universal.

## Workarounds that did not work

- `NIX_CURL_FLAGS="--user-agent ..."` — it is in `impureEnvVars`, but on a daemon install the value comes from the daemon's environment, not the client's.
- `nix build --option impure-env 'NIX_CURL_FLAGS=...'` — still 403; the daemon appears to reject it from a non-trusted client.
- An overlay wrapping `fetchurl` to append `curlOptsList` breaks evaluation, because `fetchurl` is not a plain function and wrapping it drops attributes other code depends on.

## Possible fixes

1. Drop the `curl/` prefix from the default agent, e.g. `Nixpkgs/$nixpkgsVersion curl/$curlVersion` or just `Nixpkgs/$nixpkgsVersion`. The 200s above suggest the prefix is what trips it.
2. Have `importCargoLock` fetch from `static.crates.io`, which does not discriminate.
3. Raise it with crates.io, if blocking a nixpkgs-identifying agent is unintended.

Happy to test any of these.

## Environment

```
nix (Lix, like Nix) 2.95.2
curl 8.20.0 (x86_64-pc-linux-gnu) libcurl/8.20.0 OpenSSL/3.6.2
x86_64-linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558620
