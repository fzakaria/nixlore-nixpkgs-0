From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: use nixpkgs cloudflared for T3 Connect
Date: Fri, 13 Nov 2026 18:35:48 +0000
Message-ID: <587795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587795
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

T3 Connect otherwise downloads its own `cloudflared` binary at runtime. Set `T3CODE_CLOUDFLARED_PATH` to `lib.getExe cloudflared` in the package wrapper, using `--set-default` to preserve user overrides. This applies to both the `t3` CLI and desktop launcher.

The change follows [OSSystems/t3code-nix](https://github.com/OSSystems/t3code-nix/blob/main/packages/t3code/package.nix) and is independent of #555921, which fixes build-time T3 Connect identifiers. The change affects only the wrapper; no source rebuild is necessary.

Assisted by ChatGPT (OpenAI GPT-6). The commit contains the required `Assisted-by:` trailer. No build or runtime test has been performed.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test`.
- [Nixpkgs Release Notes]
  - [ ] Package update: major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition.
  - [ ] Module update.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587795
base-commit: 69504d20e115d5b52bd77b509a244f62f036b282
