From: "YuriNek0" <YuriNek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] responder: fix uncaptured SMB events by runtime writes to Nix store
Date: Sun, 20 Sep 2026 05:19:32 +0000
Message-ID: <565135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565135
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bugs

The packaged Responder has two related bugs caused by runtime writes to Nix store.

Closes #255281

### SMB credential capture

Responder constructs captured-hash paths from its source directory, causing writes beneath `$out/share/Responder/logs`. Since the Nix storeis read-only, saving an SMB authentication exchange raises an exception, which would be silently ignored, causing SMB connections to fail.

The existing nixpkgs substitutions only redirect the database and session logs. They do not redirect the protocol-specific captured-hash files.

### TLS certificate generation

Responder generates a self-signed TLS certificate during its first normal initialization. The packaged source contains the generation script but it writes the generated key / certificate to read-only Nix store. Certificate generation therefore fails, causing HTTPS, RDP, QUIC, LDAPS, and other TLS listeners to fail.

## Fix

The wrapper now introduces `RESPONDER_STATE_DIR` environment variable (defaults to `/tmp/Responder`) , which is used for:

- Responder.db
- session and analysis logs
- protocol-specific captured credentials and hashes
- the generated TLS private key and certificate

The  certificate-generation script is patched to accept the writable certificate directory as an argument. Its interpreter is
patched for NixOS, and OpenSSL is added to the runtime environment.

The wrapper intentionally does not create /tmp/Responder as the directory specified in `RESPONDER_STATE_DIR` will be created by Responder itself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (not applicable as `RESPONDER_STATE_DIR` defaults to `/tmp/Responder`) 
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. (not applicable)
  - [ ] Module update: when the change is significant. (not applicable)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation Disclosure

OpenCode using OpenAI `gpt-5.6-sol` assisted with investigation, implementation, testing, and preparation of this pull request. The submitter manually reviewed and is responsible for the resulting changes.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565135
base-commit: cbf1b9e1815e4c8970fa983de3ce085e25a155ba
