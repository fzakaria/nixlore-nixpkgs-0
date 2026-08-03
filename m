From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deno: fix find expression in preInstall, move libdenort.so to its own output
Date: Mon, 03 Aug 2026 12:28:58 +0000
Message-ID: <548804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548804
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix find expression in preInstall
   `-delete` only applied to the last -name branch, so libtest_ffi and
   libswc_common stayed in the package. Parenthesize the -o chain.
- Move libdenort.so to its own output
   Move it out of $out into a dedicated libdenort output to reduce the deno
   closure size, like denort already is (5e8a08a2a8c8).
   libdenort.so is large (~112M) and not linked by the deno CLI. It is the
   base for `deno desktop`, and upstream ships it as a separate artifact.

Before:
```
$ du -sh /nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/*/*  
138M	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/bin/deno
16K	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/bin/dx
112M	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/lib/libdenort.so
440K	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/lib/libtest_ffi.so
368K	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/share/bash-completion
484K	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/share/fish
360K	/nix/store/1w42p7jj0dmw525pnnlsj9496fsb30fc-deno-2.9.4/share/zsh
```
After:
```
$ du -sh /nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/*/*  
138M	/nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/bin/deno
16K	/nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/bin/dx
368K	/nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/share/bash-completion
484K	/nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/share/fish
360K	/nix/store/2xg5nni7hdqbrl7vk2dbql6k9y875bh2-deno-2.9.4/share/zsh
```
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548804
base-commit: e173cf8ae013574d105658088bf25bf0b560e378
