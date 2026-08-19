From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama-cpp, whisper-cpp: bundled GGML libraries collide in buildEnv
Date: Wed, 19 Aug 2026 19:51:06 +0000
Message-ID: <554440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554440
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11)
- Reproduced at `afe3d8ac4395617bdcdac9f188ac8717a062e014`

## Describe the bug

`llama-cpp` and `whisper-cpp` build individually, but cannot coexist in a `buildEnv` or user profile. Both default outputs install different bundled GGML ABIs under the same unversioned paths, including `lib/libggml-base.so` and `lib/libggml.so.0`.

At the reproduced revision:

- `llama-cpp` 10408 provides GGML 0.19.0.
- `whisper-cpp` 1.9.2 provides GGML 0.18.1.

## Steps to reproduce

```bash
nix build --no-link --impure --expr '
  let
    pkgs = import (builtins.getFlake
      "github:NixOS/nixpkgs/afe3d8ac4395617bdcdac9f188ac8717a062e014") {
      system = "x86_64-linux";
    };
  in
  pkgs.buildEnv {
    name = "ggml-collision";
    paths = [ pkgs.llama-cpp pkgs.whisper-cpp ];
  }
'
```

## Expected behaviour

Both CLI packages should be installable in the same profile without selecting one package's incompatible GGML libraries over the other.

## Relevant log output

```console
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `...-whisper-cpp-1.9.2/lib/libggml-base.so` and
  `...-llama-cpp-10408/lib/libggml-base.so`
hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
```

## Additional context

The executables contain absolute `DT_RUNPATH` entries to their own package outputs. A downstream workaround that projects both packages with `pathsToLink = [ "/bin" "/share" ]` preserves the CLIs and completions while excluding the colliding `/lib` trees; representative llama and whisper commands run successfully in the combined environment.

A durable Nixpkgs fix could move application-private runtime libraries to non-default `lib` outputs for both derivations, or install them in package-private directories with matching `DT_RUNPATH`. The private library outputs should not be included in `meta.outputsToInstall`. Arbitrary priorities or `ignoreCollisions` would expose one incompatible GGML ABI globally and are not safe.

General upstream context: ggml-org/llama.cpp#11303 reports the same llama.cpp/whisper.cpp installation conflict. Upstream recommends separate prefixes for now and says versioned/external GGML is the long-term fix.

## System metadata

```text
- system: "x86_64-linux"
- host os: Linux 7.1.8-200.fc44.x86_64, Fedora Linux 44 (Workstation Edition)
- multi-user?: no
- sandbox: yes
- Nix: 2.34.8
- Nixpkgs revision: afe3d8ac4395617bdcdac9f188ac8717a062e014
```

## Notify maintainers

@booxter @philiptaron @xddxdd @yuannan @hughobrien @aviallon

---

**Note for maintainers:** Please tag this issue in your pull request description (for example, `Resolves #ISSUE`).

## Assertions

- [x] This is a bug and not a support request.
- [x] No duplicate Nixpkgs issue was found after searching issues, PRs, and commits for llama.cpp/whisper.cpp GGML and `buildEnv` collisions.
- [x] I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I have read the Nixpkgs automation/AI policy and this report complies with it.

## Automation disclosure

Prepared with assistance from OpenAI Codex (GPT-5.6). The reproducer, package outputs, ELF metadata, upstream report, and downstream workaround were manually reviewed before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554440
