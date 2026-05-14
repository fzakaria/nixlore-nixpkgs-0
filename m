From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emilua: fix fallback allocator on aarch64-linux
Date: Thu, 14 May 2026 02:50:03 +0000
Message-ID: <519988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519988
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[![](https://hydra-banner.harinn.dev/build/329274277)](https://hydra.nixos.org/build/329274277)

ZHF: #516381

This PR fixes the `emilua` package on `aarch64-linux`, after #500410 broke it due to [a regression](https://gitlab.com/emilua/emilua/-/commit/9f3964f22b2289c98b64a1af729712a862459aeb); quoting the comment I wrote in the code for this PR:

> The above commit added a fallback allocator that just calls `realloc` from libc, which is fine on x86 because [Linux userspace pointers are 47 bits on x86-64](https://docs.kernel.org/6.3/x86/x86_64/mm.html) and that aligns perfectly with LuaJIT's NaN-tagging representation: LuaJIT/LuaJIT#49
>
> But [on ARM64, Linux userspace pointers are 48 bits](https://docs.kernel.org/6.3/arm64/memory.html), so libc does not provide an allocator that can be safely used for LuaJIT. To fix that, we delete the libc-based allocator and instead use LuaJIT's own default allocator as the fallback, which is what Emilua did before the regression.

Seems like this patch should probably also be submitted upstream; does anyone know how to do that? I've used GitLab years ago but for some reason I can't figure out how to use the current UI.

Disclosure: GPT-5.5 (via Codex) diagnosed the root cause and suggested an initial patch, then explained the issue to me in enough detail that I understood it, at which point I proposed a different patch which is what this PR uses.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519988
base-commit: 7e1df0b2e908a2237343d464847f37a226709849
