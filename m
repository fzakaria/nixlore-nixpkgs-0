From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-lc: restore postFixup dropped in 1.65.0 bump
Date: Tue, 28 Apr 2026 15:39:21 +0000
Message-ID: <514443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514443
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Commit 6ff493e7a8c3 (\`aws-lc: 1.56.0 -> 1.65.0\`) silently dropped \`postFixup\` along with the version bump — no mention in the commit message. The hook was clearing a broken \`INTERFACE_INCLUDE_DIRECTORIES\` that AWS-LC bakes into its generated \`*-targets.cmake\` files: \`_IMPORT_PREFIX\` is hardcoded to \`\$out\`, but headers live in \`\$dev/include\` under multi-output splitting, so consumers using \`find_dependency(LibCrypto)\` fail to locate them.

The fix updates the substitution pattern to match AWS-LC's current cmake output format, which prepends a generator expression (\`\$<\$<BOOL:1>:>;\`) that didn't exist in older releases. That change in upstream output is almost certainly why the original \`--replace-fail\` was silently aborting and the bump's author removed the hook rather than investigating.

This unblocks downstream CMake consumers of aws-lc, including s2n-tls's \`aws-lc\` crypto backend (see #s2n-tls-backends companion PR).

The fix also covers \`ssl-targets.cmake\` (same defect, same fix) so future consumers of \`AWS::ssl\` don't hit the same wall.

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514443
base-commit: a154bc518d0e3058ef2f6cce81e88c2efbe7be95
