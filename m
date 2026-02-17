From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librechat: patch publicPath to match uploads/imageOutput
Date: Tue, 17 Feb 2026 05:52:33 +0000
Message-ID: <491295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491295
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches `publicPath` to match the `uploads` and `imageOutput` directories. Previously, image uploads would not work as libreChat would upload them to `imageOutput` but attempt to read them from the `publicPath` which remained in the nix store.

Now, image uploads work and are appropriately passed to the model.

Before:

https://github.com/user-attachments/assets/bbc17649-9c70-4796-8042-d5e676dc1f3f

https://github.com/user-attachments/assets/a608913f-843d-4406-b1d1-de44ff6c8262

After:
https://github.com/user-attachments/assets/c85a82ca-3e29-4675-a1a2-096e93061854

Closes #491279

I tested other basic functionality in librechat but I'm unsure if this might break something else. I'd appreciate a once-over from someone who is more familiar with the librechat codebase.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491295
base-commit: 73e605daed8697375950ef65d058cf6369161b67
