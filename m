From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?makemkv:_build_fails_=E2=80=94_download_server_returns_HTTP_403?= =?utf-8?q?_over_http_(https_works)?=
Date: Mon, 20 Jul 2026 09:17:40 +0000
Message-ID: <543778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543778
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

Add `makemkv` to your packages (or `nix-build -A makemkv`).

### Describe the bug

`makemkv`'s sources are fetched from `http://www.makemkv.com/download/...` (both the primary and the `/old/` fallback URLs, for `makemkv-bin` and `makemkv-oss`). `www.makemkv.com` now returns **HTTP 403 for plain-http requests** and only serves the tarballs over **https**, so the fixed-output derivation can no longer download its sources and the build fails:

```
error: cannot download makemkv-bin-1.18.4.tar.gz from any mirror
curl: (22) The requested URL returned error: 403
```

This is a URL-scheme problem, not a version or hash problem — the tarballs and their content hashes are byte-for-byte identical over https.

### Reproduction (current master, 1.18.4)

```
$ curl -sSo /dev/null -w '%{http_code}\n' http://www.makemkv.com/download/makemkv-bin-1.18.4.tar.gz
403
$ curl -sSo /dev/null -w '%{http_code}\n' https://www.makemkv.com/download/makemkv-bin-1.18.4.tar.gz
200
```

### Fix

Switching the four download URLs from `http://` to `https://` fixes the fetch (no hash change needed). PR: #543776.

Affects released channels too — worth backporting to `release-26.05` and `release-25.11`.

### Notify maintainers

@jchv

---

*Disclosure (per CONTRIBUTING.md automation/AI policy): this report was drafted with Claude Code (Claude Opus 4.8), with me as the responsible human in the loop; the failure and fix were reproduced/verified locally.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543778
