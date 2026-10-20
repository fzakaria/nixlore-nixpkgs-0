From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: programs embedding CA certificates
Date: Tue, 20 Oct 2026 17:13:00 +0000
Message-ID: <576475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576475
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sub-part of https://github.com/NixOS/nixpkgs/issues/576485

With CVE-2026-111943 / https://emudhra.we-have-a-problem.com/ https://bugzilla.mozilla.org/show_bug.cgi?id=2083449, we have to figure out a way to rotate certificates in all the packages.

The best posture would be for nixpkgs to have a single package / certificate list to update.

I wanted to check how many packages bundle the certificates and need to be patched manually. This list was generated using this scanner: https://github.com/zimbatm/nix-cacert-scan

## Tracking

The list is split into one issue per category. Tick entries and link PRs there. "Ticked" counts entries with a PR or with no change needed, as of 2026-11-09.

| Category | Packages | Ticked | Fix | Tracking |
| --- | ---: | ---: | --- | --- |
| Vendored PEM bundle | 95 | 66 | Symlink the file to `${cacert}/etc/ssl/certs/ca-bundle.crt`, or point the program at it | #576541 |
| Bundle inside a wheel, jar or zip | 88 | 14 | Patch the bundle inside the archive at build time, or make the code use the system store | #576542 |
| Java keystore | 37 | 28 | Generate the keystore from `${cacert}` at build time (`jre-generate-cacerts`) | #576543 |
| Compiled into a binary | 663 | 51 | Make the program use the system store, or bump the embedded root list | #576544 |
| **Total** | **883** | **159** | | |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576475
