From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] s2n-tls: add crypto backend selection
Date: Tue, 28 Apr 2026 15:42:03 +0000
Message-ID: <514447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514447
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds a \`cryptoBackend\` argument selecting among \`openssl\` (default), \`aws-lc\`, \`libressl\`, and \`boringssl\`. PQ key exchange is gated to the \`aws-lc\` backend (the others don't support it).

The \`boringssl\` backend pulls in libstdc++ (libc++ on darwin) at link time so consuming executables don't see undefined \`std::nothrow_t\` and similar references — boringssl in nixpkgs is static-only and contains C++ code, but s2n-tls is otherwise linked with the C driver and therefore wouldn't carry the C++ runtime via \`DT_NEEDED\` without this nudge.

Also bumps to 1.7.2 (already current upstream).

### Why this matters

The default \`openssl\` build remains the path of least surprise for existing consumers. The other backends are useful for:

- **aws-lc** — PQ key exchange (Kyber/MLKEM-768), and pairs naturally with the \`aws-lc-fips-{validated,recommended}\` packages (companion PR).
- **libressl** — projects that have a libressl preference for security/auditability reasons.
- **boringssl** — projects that already pin against boringssl.

### Compat note

This PR depends on aws-lc's postFixup being restored (see companion PR for \`aws-lc\`); without it, building s2n-tls with \`cryptoBackend = \"aws-lc\"\` fails because aws-lc's cmake config files claim headers are at \`\$out/include\` (which is empty under multi-output splitting). That fix is upstream-applicable on its own and should land first.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at \`passthru.tests\`.
- [ ] Ran \`nixpkgs-review\` on this PR. Deferred to OfBorg.
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Built and tested s2n-tls with \`cryptoBackend\` set to \`openssl\` (default), \`aws-lc\`, and \`boringssl\` on x86_64-linux. The \`libressl\` backend is wired identically to the others; reverse-dep build via OfBorg will exercise it.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514447
base-commit: 368805f40b0e28bfa2c435d9beffe2a81515756a
