From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ratspeak: 1.0.25 -> 1.0.34
Date: Mon, 31 Aug 2026 20:01:46 +0000
Message-ID: <558521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558521
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing:
```
   Compiling notify-rust v4.17.0
   Compiling async-fs v2.2.0
   Compiling async-net v2.0.0
   Compiling ogg v0.9.2
   Compiling rfd v0.15.4
   Compiling ratspeak-tauri v1.0.31 (/build/source/crates/ratspeak-tauri)
   Compiling ratspeak-runtime v1.0.31 (/build/source/crates/ratspeak-runtime)
error[E0432]: unresolved import `lxmf_core::router::RouterStateSnapshot`
  --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:29:46
   |
29 |     LxmRouter, OutboundAction, RouterConfig, RouterStateSnapshot, plan_direct_delivery,
   |                                              ^^^^^^^^^^^^^^^^^^^ no `RouterStateSnapshot` in `router`

   Compiling ashpd v0.11.1
error[E0599]: no method named `state_snapshot` found for struct `LxmRouter` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3166:39
     |
3166 |             router_state: self.router.state_snapshot(),
     |                                       ^^^^^^^^^^^^^^ method not found in `LxmRouter`

error[E0599]: no method named `state_snapshot` found for struct `LxmRouter` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3201:70
     |
3201 |                 .then(|| (self.lxmf_storage_dir.clone(), self.router.state_snapshot())),
     |                                                                      ^^^^^^^^^^^^^^ method not found in `LxmRouter`

error[E0599]: no method named `with_persisted_bluetooth_enabled` found for struct `RNodeStartupOptions` in the current scope
  --> /build/source/crates/ratspeak-runtime/src/rns.rs:31:36
   |
31 |     RNodeStartupOptions::default().with_persisted_bluetooth_enabled()
   |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ method not found in `RNodeStartupOptions`

   Compiling sharded-slab v0.1.7
   Compiling ratspeak v1.0.31 (/build/source/src-tauri)
   Compiling matchers v0.2.0
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.10
   Compiling nu-ansi-term v0.50.3
   Compiling pollster v0.4.0
   Compiling urlencoding v2.1.3
   Compiling tracing-subscriber v0.3.23
   Compiling tauri-plugin-single-instance v2.4.3
Some errors have detailed explanations: E0432, E0599.
For more information about an error, try `rustc --explain E0432`.
error: could not compile `ratspeak-runtime` (lib) due to 4 previous errors
warning: build failed, waiting for other jobs to finish...
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558521
base-commit: b58c788219900f3b8249bdba722bdd542c9cab1e
