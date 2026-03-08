From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dpkg: 1.23.5 -> 1.23.6
Date: Sun, 08 Mar 2026 20:50:11 +0000
Message-ID: <498019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498019
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes CVE-2026-2219: `dpkg-deb` did not properly validate the end of the data stream when decompressing a zstd-compressed `.deb` archive, which could result in denial of service (infinite CPU-spinning loop).

The fix commit [`6610297a`](https://git.dpkg.org/cgit/dpkg/dpkg.git/commit/?id=6610297a62c0780dd0e80b0e302ef64fdcc9d313) (`libdpkg: Terminate zstd decompression when we have no more data`) is included in upstream 1.23.6.

#closes #497805

## Testing

- Built locally on `aarch64-darwin` ✅
- `nixpkgs-review rev HEAD` passed (dpkg built successfully; 5 pre-existing unrelated failures) ✅
- `versionCheckHook` confirmed binary reports `1.23.6` ✅

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498019
base-commit: 0b161956946456cf0acda431e7c97298bf929cdf
