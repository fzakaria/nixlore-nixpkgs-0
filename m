From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-build: use dsymutil from the store
Date: Sun, 22 Nov 2026 02:36:45 +0000
Message-ID: <591138.c7073013609@nixpkgs.nixlore.dev>
In-Reply-To: <591138@nixpkgs.nixlore.dev>
References: <591138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591138#issuecomment-7073013609
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though this PR only affects Darwin, I checked the impact on Linux. Swift and the packages depending on it still build successfully there.

nixpkgs-review result:

* Tested on `x86_64-linux` with `nixpkgs-review pr 591138` against the current `master`.
* 16 packages built successfully, including `swift`, `swiftpm`, `sourcekit-lsp`, `swift-format`, `swiftformat`, `swift-docc` and `xtool`.
* One failure in `xtoolBuildHook`: the build requires a locally downloaded `Xcode.app` from Apple. This is an external requirement and is not related to this PR.

The PR only affects Darwin. The fix does not change anything on Linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591138`
Commit: `2bf7f5e979aefe08fa636420899f2609019968bd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xtoolBuildHook

  :white_check_mark: 16 packages built:

- age-plugin-se
- cgtcalc
- mask
- open-apple-macros
- prefetch-swiftpm-deps
- protoc-gen-swift
- sourcekit-lsp
- swift
- swift-format
- swiftPackages.swift-build
- swiftPackages.swift-docc
- swiftPackages.swiftly
- swiftPackages.swiftpm
- swiftformat
- unxip
- xtool

---

Note: This comment was created with the help of a translation tool.
