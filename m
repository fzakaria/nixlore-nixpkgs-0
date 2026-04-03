From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Fri, 03 Apr 2026 13:15:03 +0000
Message-ID: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a small fetchgit-based wrapper for Hugging Face Hub repositories, based on Git LFS.

Solves #506302

The new fetcher accepts a repoId plus either rev or tag, supports the model, dataset, and space namespaces.
I also added documentation for the new fetcher.

Here is how I use it with `llama-cpp`:
```nix
  { pkgs, ... }:
  let
    qwen3_6_27BModel = pkgs.fetchFromHuggingFaceGGUF {
      modelRef = "unsloth/Qwen3.6-27B-MTP-GGUF:UD-Q4_K_XL";
      rev = "84362f6d157c935ba13228710689cce2922e408a";
      hash = "sha256-2xklQBFUFg7VrNmgYUD5omnoZSyFb7JEp19B/00nFTk=";
      mmprojHash = "sha256-ofbDBVhianIiMF6xoXRfo+lVoDqvULZ7KY95bycXxcc=";
    };
  in
  {
    services.llama-cpp = {
      enable = true;
      package = pkgsCudaLocal.llama-cpp;
      model = qwen3_6_27BModel.modelPath;

      # Optional: only needed if you want the fetched mmproj.
      extraFlags = [
        "--mmproj"
        qwen3_6_27BModel.mmprojPath
      ];
    };
  }

```
Assisted-by: OpenAI Codex (GPT-5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506303
base-commit: 8d704def0fc91d80d2ffcf23ae4b08cb055308f0
