From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.certifi: contents() fails decoding NSS bundle when NIX_SSL_CERT_FILE is unset
Date: Fri, 30 Oct 2026 20:42:23 +0000
Message-ID: <581131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581131
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bug

`python3Packages.certifi.contents()` raises `UnicodeDecodeError` when `NIX_SSL_CERT_FILE` is unset and `contents()` is called before `where()`.

Verified at Nixpkgs `31ecbaca1bdefa45dffc409f0250bd8039ea0010`: certifi 2026.07.22, Python 3.14.8, NSS CA certificates 3.131.1.

## Reproduction
```sh
nix shell --impure --expr 'let p = import (builtins.getFlake "github:NixOS/nixpkgs/31ecbaca1bdefa45dffc409f0250bd8039ea0010") {}; in p.python3.withPackages (ps: [ ps.certifi ])' --builders '' --cores 1 --max-jobs 1 --command env -u NIX_SSL_CERT_FILE python -c 'import certifi; certifi.contents()'
```
Expected: the CA bundle contents as a Python string.

Actual:
```text
UnicodeDecodeError: 'ascii' codec can't decode byte 0xc5 in position 261945: ordinal not in range(128)
```
## Cause and scope

`pkgs/development/python-modules/certifi/default.nix` replaces upstream's ASCII bundle with the NSS bundle, which contains UTF-8 comments (8 non-ASCII bytes in this version). In `env.patch`, the Python >=3.11 `contents()` fallback still uses `read_text(encoding="ascii")`; the Python <3.11 fallback already uses UTF-8. This is a Nixpkgs patch/bundle integration mismatch, not a failure of upstream's original ASCII bundle.

Calling `certifi.where()` first initializes `_CACERT_PATH`, after which `contents()` takes the patched UTF-8 branch and succeeds (465572 characters). The same bundle parses successfully with `ssl.SSLContext.load_verify_locations(cafile=certifi.where())` (169 CA certificates). This report concerns the text API and call-order dependence, not a general TLS or `where()` failure.

Suggested fix: use UTF-8 consistently in the >=3.11 fallback, and add a test that unsets `NIX_SSL_CERT_FILE` and calls `contents()` before `where()` in a fresh Python process.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581131
