From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] onnxruntime: fix build with protobuf 34
Date: Mon, 09 Mar 2026 21:57:28 +0000
Message-ID: <498363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498363
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and downgrade unused variable errors to warnings.

Protobuf 34 introduces `[[nodiscard]]` on many functions which leads to compilation errors due to `-Werror`. Accordingly, we patch in some checks to make sure the result of Protobuf serialization calls is `true` (as this signifies success). This patch isn't particularly pretty, but when I took a glance, I couldn't find changes from upstream or other distros with similar fixes. Alternatives: pass `-Wno-error` for this, downgrade to `protobuf_33`.

Additionally, several build failures have appeared as a result of `-Werror=unused-variable`, which is rather useless to Nixpkgs as a downstream of onnxruntime. We downgrade them to non-fatal warnings accordingly. Alternative: patch them out instead of just ignoring.

I'm no expert on this ecosystem, C++, or basically anything else involved; this is just my attempt at fixing these build failures I encountered. From what I can tell, an update to the latest release would still not resolve these issues. If there are better approaches, please feel free to let me know / take that alternative in another PR. :)

Failing Hydra builds (Darwin has not yet built due to OpenBLAS failures):
- x86_64-linux: https://hydra.nixos.org/build/323743839
- aarch64-linux: https://hydra.nixos.org/build/323743837

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498363
base-commit: 28a1816c417202bd0f4d7955a925f00627b52c67
