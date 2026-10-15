From: "laontme" <laontme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mailgpg: init at 0.3.1
Date: Thu, 15 Oct 2026 12:02:17 +0000
Message-ID: <574425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574425
X-GitHub-Login: laontme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the upstream signed MailGPG 0.3.1 macOS application bundle, an Apple Mail extension for OpenPGP signing, encryption, decryption, and verification. Uses 7zz to extract the APFS disk image and disables fixups to preserve the host app and embedded extension signatures.

This is a draft: upstream currently searches fixed Homebrew/GPG Suite paths and cannot discover Nix-installed GnuPG. A compatible upstream signed release is needed before a complete Homebrew-free installation can be validated. Installing the app also requires a user launch agent exposing `com.mahaupt.mailgpg.gpgservice` and enabling the extension in Apple Mail. Those user configuration changes are outside this package.

Validation on aarch64-darwin:
- `nix-build --no-out-link -A mailgpg` succeeds.
- `nixfmt --check pkgs/by-name/ma/mailgpg/package.nix maintainers/maintainer-list.nix` passes.
- `codesign --verify --deep --strict` passes on the built app, including its embedded extension, outside the agent tool sandbox.
- Release contains arm64 and x86_64 executables; x86_64-darwin has not been tested.
- Extension registration and end-to-end mail operations with Nix GnuPG are not yet tested.

Remaining before ready for review:
- [ ] Upstream signed release with Nix GPG/pinentry discovery.
- [ ] Document and verify declarative launch agent setup.
- [ ] Verify extension registration and sign/verify/encrypt/decrypt with disposable keys and messages.

Adds laontme to the maintainer list.



Automation disclosure: The package, maintainer entry, commit messages, and this PR description were prepared with OpenAI Codex (GPT-6). Codex also ran the build, formatting, and signature checks reported above. This remains a draft; full human review and the outstanding runtime validation are required before it is marked ready. Both commits include Assisted-by trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574425
base-commit: 75086465208befb2a228a3f770582db0a5a9ad24
