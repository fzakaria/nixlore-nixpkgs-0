From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systems: set rust.platform.env as rustc does
Date: Mon, 15 Jun 2026 15:10:46 +0000
Message-ID: <531986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531986
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc allows code to perform compile-time tests against target_env [0],  which is a function of the target triple. There isn't provision in  Nixpkgs for learning target_env, however. That doesn't affect rustc's  evaluation of cfg guards in Rust code - rustc knows perfectly well what  target_env is - but it _does_ affect the env vars passed to a build  script set by buildRustCrate, which is presently hard-coded to gnu, and  also affects any Nix code looking to branch on target_env.

Being able to access target_env is very relevant to, for example, WASI  as (using Rust terminology) wasm32-wasip1 and wasm32-wasip2 differ only  by target_env, with identical target_arch and target_os values. Properly  reflecting target_env may also fix some random musl issues if you're a  bit lucky.

This commit adds a new attr, rust.platform.env, which reflects the  target_env that rustc will set for the target, and wires it up in  buildRustCrate. In isolation, this change mostly only affects build  scripts checking target_env, but crate2nix will greatly benefit from  being able to accurately resolve the dep graph (which can also vary  depending on target_env).

The target triple -> target_env function resists Kolmogorov compression:  it's irregular and, though there are some patterns, there are lots of  special cases. So, I have done the stupidest possible thing and scraped  out all of the targets with non-empty target_env values and dumped that  into an attrset. This attrset will progressively get out of date as  rustc adds new platforms, but updating it should be simple enough - I've  included the generation script as a comment.

There are some other configuration options not being reflected in Nix. I  have left those alone, but, in the future, maybe this can be extended to  just dumping all of them into an attrset and then reflecting them in  rust.platform. It might even make sense to convert the existing code  producing rust.platform to just looking up from an attrset and to 'do  what rustc does'.

I would have liked to have added a test targetting a platform with a  non-empty non-GNU target_env, but all of the yaks were quite hairy.

Fixes https://github.com/NixOS/nixpkgs/issues/436832

[0]: https://doc.rust-lang.org/reference/conditional-compilation.html#r-cfg.target_env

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531986
base-commit: f33dfbd5785f0a1d9d25d674bd169f0479b4dd24
