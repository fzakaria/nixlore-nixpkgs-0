From: "DeepslateQAQ" <DeepslateQAQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qq: downloads now require a time-limited signed URL (403 without it)
Date: Thu, 01 Oct 2026 14:31:41 +0000
Message-ID: <569048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569048
X-GitHub-Login: DeepslateQAQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Update:** this is already being fixed in #564893 (`qq: 3.2.32 -> 3.2.34`), which replaces `fetchurl` with a fixed-output fetcher that signs at build time — the same approach suggested below, using the same `trpc.qqntv2.urlsign.UrlSign/GetSign` endpoint. It is approved by a package maintainer. Treat this issue as a reference/duplicate; feel free to close it once that PR lands.

## Summary

The Linux QQ installers referenced by `pkgs/by-name/qq/qq/sources.nix` are moving to URLs that only work with a short-lived signature, so a plain `fetchurl`/`nix-prefetch-url` gets HTTP 403 once `qq` is bumped to the current release.

## Evidence

The vendor JSON (`https://qq-web.cdn-go.cn/im.qq.com_new/latest/rainbow/pcConfig.json`) currently advertises:

- x86_64: `https://qqdl.gtimg.cn/qqfile/QQNTV2/9.9.36/release/9ee04bef/QQ_3.2.34_260924_amd64_01.deb` → **HTTP 403**
- aarch64: `https://qqdl.gtimg.cn/qqfile/QQNTV2/9.9.36/release/9ee04bef/QQ_3.2.34_260924_arm64_01.deb` → **HTTP 403**

The older path still listed for 3.2.32 (`/qqfile/QQNT/9.9.33/release/3f89efc5/...`) returns **200** without a signature, which is why the current `sources.nix` entry builds. That will stop being true as soon as the package is bumped to the current release.

The signature comes from the endpoint the official download page uses:
```
POST https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign
content-type: application/json
x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}
Origin/Referer: https://im.qq.com
body: {"url":"<installer url>"}
```
`data.url` is the same path with `?sign=<hex>&t=<unix ts>` appended. Both values are recomputed per request and `t` is a timestamp, so the signed URL is time-limited and cannot be pinned in `sources.nix`.

## Suggested fix (self-contained, no third party)

Because the signing endpoint is unauthenticated and just returns a normal HTTPS URL, the derivation can perform the signing itself and still keep the usual fixed-output guarantees:

1. POST the installer URL to `trpc.qqntv2.urlsign.UrlSign/GetSign` (as above) and read `data.url`.
2. Download that URL.
3. Keep `hash =`/`outputHash =` pinned exactly as today.

That resolves the URL dynamically while content integrity is unchanged, so it stays maintainable inside nixpkgs and does not depend on any external service. The one caveat is the request must carry the vendor `Origin`/`x-oidb` headers, which `fetchurl` alone cannot do; a small `runCommand`/fixed-output derivation (or an `update.sh`-time signer plus a pinned hash, if the vendor ever serves a stable URL again) would be needed.

## Alternatives considered

- Keep following the vendor download page in case a stable unsigned URL returns for older releases (the `QQNT` path still works today, for 3.2.32).
- Use a signing proxy that maps the stable path to a fresh signature via HTTP 302 (see the stopgap below).

## Stopgap currently in use (third-party, non-official)

I run a small signing proxy purely as a temporary workaround for my own packaging:

- `https://qqdl.aflare.top/qqfile/<original path>` → `302` to a freshly signed `qqdl.gtimg.cn` URL
- handler source: https://github.com/DeepslateQAQ/qq-download-worker

It is **not** an official Tencent service, it is self-hosted by me, and availability depends on that endpoint, so it is not proposed as the nixpkgs solution. It only demonstrates that a 302 to a freshly signed URL works with `fetchurl`: `nix-prefetch-url https://qqdl.aflare.top/qqfile/QQNTV2/9.9.36/release/9ee04bef/QQ_3.2.34_260924_amd64_01.deb` returns the same content hash as the official file.

The goal of this issue is to flag the vendor change before the `qq` package silently breaks on its next version bump.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569048
