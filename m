From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aws-lc-fips-{validated,recommended}: init at 2.0.0 / 3.3.0
Date: Tue, 28 Apr 2026 15:40:51 +0000
Message-ID: <514445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514445
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds two FIPS variants of AWS-LC, each with its own update policy:

- **\`aws-lc-fips-validated\`** (2.0.0) — tracks the latest AWS-LC-FIPS release that carries an active NIST FIPS 140-3 validation certificate. Currently certificate [#4759](https://csrc.nist.gov/projects/cryptographic-module-validation-program/certificate/4759) (dynamic) and [#4816](https://csrc.nist.gov/projects/cryptographic-module-validation-program/certificate/4816) (static).
- **\`aws-lc-fips-recommended\`** (3.3.0) — tracks the latest AWS-LC-FIPS release. Not yet NIST-validated but addresses CVEs in the validated track. Suited to consumers that need FIPS-style crypto behavior plus current security fixes, but don't strictly require an active cert.

Both follow AWS-LC's NIST security policy build procedure: \`clangStdenv\` (the FIPS delocator tool expects clang), \`-DFIPS=1\`, and the documented build steps (vendored Go modules where the upstream tarball ships them; \`-mod=vendor\` toggle exposed via \`useVendoredGo\` in spirit).

### Auto-update story

The validated variant is wired to read aws-lc's [proposed \`FIPS_VERSIONS.json\`](https://github.com/aws/aws-lc/issues/3184) so r-ryantm bumps stay within the AWS-LC-curated validated set. While the metadata file isn't yet merged upstream, the script accepts a \`FIPS_VERSIONS_URL\` env var for testing against a local AWS-LC fork, and degrades gracefully (errors loudly) until upstream lands the file.

The recommended variant uses \`nix-update-script\` with a \`--version-regex 'AWS-LC-FIPS-(.*)'\` filter so it ignores mainline aws-lc tags (\`vX.Y.Z\`) and tracks only \`AWS-LC-FIPS-*\` releases.

### Build environment compat

\`aws-lc-fips-validated\` (2.0.0, Oct 2023) needs two compat flags for the current toolchain:
- \`-DCMAKE_POLICY_VERSION_MINIMUM=3.5\` — its \`CMakeLists.txt\` declares \`cmake_minimum_required(VERSION <3.5)\`, which CMake 4.x refuses without this override.
- \`-Wno-error=unterminated-string-initialization\` — clang 21+ flags AWS-LC's intentionally non-null-terminated AES key / DRBG constants in the FIPS self-check; the code can't be changed without invalidating the FIPS module.

The recommended variant (3.3.0) builds clean against current toolchains.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at \`passthru.tests\`.
- [ ] Ran \`nixpkgs-review\` on this PR. (Brand-new packages, zero reverse deps.)
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514445
base-commit: a154bc518d0e3058ef2f6cce81e88c2efbe7be95
