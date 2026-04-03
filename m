From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Nix fetcher fetchFromHuggingFace
Date: Fri, 03 Apr 2026 13:12:47 +0000
Message-ID: <506302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506302
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Software like `python3Packages.transformers` or `python3Packages.openai-whisper`, and software that rely on them, tend to do download model weights during first execution.

This makes the execution time slower and less predictable, but also adds network calls in environments where they may not be welcome, such as embedded devices and read-only filesystems.

Network calls are also not allowed in the Nix build sandbox, making it difficult to run the test suites of these packages.

## Solution

Providing a fetcher, similar to `fetchFromGitHub`, but for Hugging Face models would be the most user-friendly solution.

Usage could be something like:
```nix
      model = fetchFromHuggingFace {
        repoId = "gpt2";
        rev = "0123456789abcdef0123456789abcdef01234567";
        hash = lib.fakeHash;
      };
```

## Alternatives

Under the hood, Hugging Face offers a Git LFS interface, so using Git LFS itself is an alternative currently supported, but is less user-friendly than a dedicated fetcher. Hence the creation of [dedicated fetchers](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506302
