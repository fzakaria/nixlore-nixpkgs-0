From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] invidious: unpin crystal version
Date: Sun, 24 May 2026 17:31:12 +0000
Message-ID: <523693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523693
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this fixed the following issue I was running into on my homeserver:
```
invidious-start[114324]: Invalid memory access (signal 11) at address 0x0
invidious-start[114324]: [0x5df980647c56] ?? +103326182308950 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x5df9806472fb] ?? +103326182306555 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x73cd582419c0] ?? +127325784250816 in /nix/store/7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib/libc.so.6
invidious-start[114324]: [0x73cd58cf5ea6] GC_generic_malloc_many +742 in /nix/store/1ngdf6ag33bs7wfiszghah0yvkl5rnyd-boehm-gc-8.2.8/lib/libgc.so.1
invidious-start[114324]: [0x73cd58cf6549] GC_malloc_kind +313 in /nix/store/1ngdf6ag33bs7wfiszghah0yvkl5rnyd-boehm-gc-8.2.8/lib/libgc.so.1
invidious-start[114324]: [0x5df980761074] ?? +103326183460980 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x5df98075dccb] ?? +103326183447755 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x5df98075d336] ?? +103326183445302 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x5df98064577d] ?? +103326182299517 in /nix/store/jg0jw2bbxr3wcnirg512p65xbcwjszcl-invidious-2.20260207.0/bin/invidious
invidious-start[114324]: [0x0] ???
systemd[1]: invidious.service: Main process exited, code=exited, status=11/n/a
```
It happened only occasionally but would cause Invidious to crash around 10s after startup when it did.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/523693
base-commit: b40a34fc91e933700f90cc8fb6633851d1fc244e
