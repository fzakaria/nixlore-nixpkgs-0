From: "mchataigner" <mchataigner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: CLAUDE_CODE_CERT_STORE=system breaks TLS on darwin (UNABLE_TO_GET_ISSUER_CERT_LOCALLY)
Date: Mon, 26 Oct 2026 12:33:09 +0000
Message-ID: <579204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579204
X-GitHub-Login: mchataigner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since #576509, the `claude-code` wrapper sets
`--set-default CLAUDE_CODE_CERT_STORE system`. On aarch64-darwin every request
then fails:

```
API Error: Unable to connect to API: SSL certificate verification failed (UNABLE_TO_GET_ISSUER_CERT_LOCALLY).
```

The PR describes the system store as "SSL_CERT_FILE or /etc/ssl/certs", which is
how it works on Linux. On macOS, Bun (which claude-code is compiled with) reads
the **keychain** for its system store, not those files. It returns only the
certificates that are explicitly trusted in the keychain search list, and that
list leaves out Apple's built-in roots (in
`/System/Library/Keychains/SystemRootCertificates.keychain`). Unless the user
has added public roots to a keychain themselves, nothing on the public web
verifies.

`claude --debug` shows it:

```
CA certs: stores=system, extraCertsPath=undefined
CA certs: Loaded 1 system CA certificates
```

On my machine the one certificate is Apple's "Developer ID Certification
Authority" intermediate from the login keychain.

### Steps to reproduce

On aarch64-darwin with claude-code 2.1.309 (Bun v1.4.4):

1. `claude -p 'reply ok'` fails with the error above.
2. `CLAUDE_CODE_CERT_STORE=bundled claude -p 'reply ok'` and
   `CLAUDE_CODE_CERT_STORE=bundled,system claude -p 'reply ok'` both work.
3. `SSL_CERT_FILE` has no effect: pointing it at the full cacert bundle, at a
   file that holds only the needed root (GTS Root R4), or at a nonexistent path
   all still give "Loaded 1 system CA certificates".

The runtimes agree, so this is not specific to claude-code:

```sh
nix shell nixpkgs#bun nixpkgs#nodejs -c sh -c '
  bun  -e "console.log(require(\"tls\").getCACertificates(\"system\").length)"
  node -e "console.log(require(\"tls\").getCACertificates(\"system\").length)"'
# 1
# 1
```

(Bun 1.4.2 and Node 24.21.0 from nixpkgs; the same result outside any sandbox.)

The network is fine: `openssl s_client` and curl verify api.anthropic.com
against the usual Google Trust Services chain.

### Expected behaviour

claude-code connects out of the box on darwin, as it did before #576509.

### Suggested fix

Set the default only on Linux, where "system" means the cacert bundle:

```nix
${lib.optionalString stdenv.hostPlatform.isLinux ''
  --set-default CLAUDE_CODE_CERT_STORE system \
''}
```

or use `bundled,system` on darwin, which keeps the bundled roots while still
honouring CAs added to the keychain.

### Workaround

Run with `CLAUDE_CODE_CERT_STORE=bundled,system` (the wrapper uses
`--set-default`, so the environment wins), or override the package so its
installPhase sets that value.

### Metadata

- system: aarch64-darwin
- nixpkgs: nixpkgs-unstable, claude-code 2.1.309
- Built on: aarch64-darwin (macOS 27.0)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579204
