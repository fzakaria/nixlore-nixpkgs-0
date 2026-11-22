From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rayburst: give the bundled Aria2 Next engine a CA bundle
Date: Sun, 22 Nov 2026 07:32:57 +0000
Message-ID: <591623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591623
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What

Wrap the bundled `bin/aria2-next` engine so it can find a CA bundle on NixOS:

`--set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt`

## Why

I use rayburst on NixOS and could not download anything with it for about two
weeks. The bundled engine is a prebuilt binary whose OpenSSL only reads CAs from
`OPENSSLDIR` (`/etc/ssl`): `cert.pem` plus a hashed `certs/` directory. NixOS
provides neither, so HTTPS downloads fail with `(20)` or `(19)`.

`--set-default` keeps an explicitly exported `SSL_CERT_FILE` winning, so users
with a private CA store are unaffected. The app spawns the same binary as its
sidecar, so wrapping it covers the GUI and direct CLI use.

## Verification

- `nix build` passes; both wrappers are ELF binary wrappers, and the engine
  wrapper contains `setenv("SSL_CERT_FILE", …, 0)`.
- Without `SSL_CERT_FILE`, the same HTTPS download fails with `(20)` before the
  change and completes after it.
- With `SSL_CERT_FILE=/nonexistent.pem`, it still fails, confirming
  `--set-default` does not override an explicit value.
- Darwin not tested (the change sits in the existing `isLinux` `postFixup`
  branch).

## AI disclosure

Produced with `omp` / `Grok 4.7`; `DeepSeek V4.1 Flash` was used for review.
The commit carries an `Assisted-by:` trailer. I reviewed the diff and ran the
checks above; I am not a domain expert in this area.

Maintainer: @ccicnce113424

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591623
base-commit: c575a82d918e14b59e4b6e8f52d899545d931bfb
