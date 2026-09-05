From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mprime:_source_fails_to_fetch_=E2=80=94_download.mersenne.ca_no?= =?utf-8?q?w_redirects_to_a_Google_Drive_HTML_page?=
Date: Sat, 05 Sep 2026 20:01:05 +0000
Message-ID: <560309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560309
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`mprime` no longer builds, because its source cannot be fetched.

The pinned URL `https://download.mersenne.ca/gimps/v31/31.04/p95v3104b02.source.zip` now HTTP 302-redirects to Google Drive, which serves an HTML "Virus scan warning" page instead of the archive. `fetchzip` follows the redirects, downloads that 2438-byte HTML page, and `unzip` fails on it.

This is a fixed-output derivation, so the failure reproduces everywhere. The binary cache cannot hold a valid output either, so any build that pulls in `mprime` breaks, not just a local one.

### Steps to reproduce

`mprime` is unfree, so allow it, or the unfree gate masks the fetch failure:
```bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure \
  github:NixOS/nixpkgs/801bef6abd86b91e51083066b83fb354a11fc640#mprime
```
### Build log (tail)
```plain
> trying https://download.mersenne.ca/gimps/v31/31.04/p95v3104b02.source.zip
> ...
> unpacking source archive /build/p95v3104b02.source.zip
> [/build/p95v3104b02.source.zip]
>   End-of-central-directory signature not found.  Either this file is not
>   a zipfile, or it constitutes one disk of a multi-part archive.  In the
>   latter case the central directory and zipfile comment will be found on
>   the last disk(s) of this archive.
> unzip:  cannot find zipfile directory in one of /build/p95v3104b02.source.zip or
>         /build/p95v3104b02.source.zip.zip, and cannot find /build/p95v3104b02.source.zip.ZIP, period.
> do not know how to unpack source archive /build/p95v3104b02.source.zip
```
### Root cause

The URL now redirects into Google Drive:
```plain
$ curl -sIL https://download.mersenne.ca/gimps/v31/31.04/p95v3104b02.source.zip
HTTP/2 302
location: https://drive.google.com/uc?id=1a_r8Ap-5tcV4USD_FyKsksRThkH1jbBC&export=download
HTTP/2 303
location: https://drive.usercontent.google.com/download?id=1a_r8Ap-5tcV4USD_FyKsksRThkH1jbBC&export=download
HTTP/2 200
content-type: text/html; charset=utf-8
```
The final response is Google Drive's interstitial, whose body begins:
```plain
<!DOCTYPE html><html><head><title>Google Drive - Virus scan warning</title>...
```
Google Drive serves this page for direct downloads of files it will not scan. Fetching the real bytes needs a `confirm` token, which a plain `fetchzip` URL cannot supply. So the archive is no longer fetchable at this URL.

### Additional context

- Package: `mprime` `31.04b02`, in `pkgs/by-name/mp/mprime/package.nix`.
- Current `src` hash: `sha256-W8ic709bgm9KbVxe1fvIEC8J8LrwwMfAajX1bKhv6EM=`.
- The URL returns 2438 bytes of `text/html` today.

### Metadata

- nixpkgs revision: `801bef6abd86b91e51083066b83fb354a11fc640`, `nixos-unstable`, last modified 2026-09-04.
- nix version: 2.35.1.

cc @dstremur (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560309
