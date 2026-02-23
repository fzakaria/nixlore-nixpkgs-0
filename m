From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deno-2.6.10
Date: Mon, 23 Feb 2026 09:52:03 +0000
Message-ID: <493261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493261
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Tries to rebuild my system with this command `sudo nixos-rebuild switch --flake .`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/322107512

### Relevant log output
```console
error: Cannot build '/nix/store/jpbmpm028kc9zr7rll327xxp9fcandq2-deno-2.6.10.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/cl3mcfy47p00f21rwfsbacnnl4n41bpv-deno-2.6.10
       Last 25 log lines:
       >     --> cli/tools/upgrade.rs:1124:10
       >      |
       > 1123 | impl CheckVersionFile {
       >      | --------------------- associated items in this implementation
       > 1124 |   pub fn parse(content: String) -> Option<Self> {
       >      |          ^^^^^
       > ...
       > 1165 |   fn serialize(&self) -> String {
       >      |      ^^^^^^^^^
       > ...
       > 1176 |   fn with_last_prompt(self, dt: chrono::DateTime<chrono::Utc>) -> Self {
       >      |      ^^^^^^^^^^^^^^^^
       >
       > warning: `deno` (lib) generated 39 warnings (run `cargo fix --lib -p deno` to apply 4 suggestions)
       >     Finished `release` profile [optimized + debuginfo] target(s) in 10m 47s
       > Executing cargoInstallPostBuildHook
       > Finished cargoInstallPostBuildHook
       > Finished cargoBuildHook
       > buildPhase completed in 10 minutes 50 seconds
       > Running phase: checkPhase
       > Executing cargoCheckHook
       > cargoCheckHook flags: -j 16 --profile release --no-default-features --features=__vendored_zlib_ng --target x86_64-unknown-linux-gnu --offline --lib --test=integration_tests -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports --skip=repl::pty_complete_expression --skip=repl::pty_complete_imports_no_panic_empty_specifier --skip=js_unit_tests::serve_test --skip=js_unit_tests::fetch_test --skip=upgrade::upgrade_prompt --skip=upgrade::upgrade_invalid_lockfile --skip=node_unit_tests::process_test --skip=sqlite_extension_test --skip=tests::test_userspace_resolver
       > error: no test target named `integration_tests` in default-run packages
       >
       > help: a target with a similar name exists: `integration_test`
       For full logs, run:
         nix log /nix/store/jpbmpm028kc9zr7rll327xxp9fcandq2-deno-2.6.10.drv
error: Cannot build '/nix/store/jx289vph90zsp5bplhsx6xab9ybisxsg-yt-dlp-2026.02.04.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mvvw138nrjf7mpycj95kqdd8s8c53p8x-yt-dlp-2026.02.04-dist
         /nix/store/pni4p4gs3whp0xnhh1xj3cb0zmbbn8aa-yt-dlp-2026.02.04
error: Cannot build '/nix/store/ai4wmc11ccwpaax8mhq04836kq3hzxq9-mpv-with-scripts-0.41.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lrd20bf6h12ar112sns9165hyhljab6-mpv-with-scripts-0.41.0
error: Cannot build '/nix/store/667hndrw5xvbpycvkivk28xfq6jzxdsb-feishin-1.6.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qwhfrkww8xgbjywg8vf8khf3vkkd03db-feishin-1.6.0
error: Cannot build '/nix/store/dli0ki9bvqagchr7dxpzlylhcflpja7x-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q3vv47zzqxq6s25bhnd8cxb26vb42m5m-system-path
error: Cannot build '/nix/store/p8d86imm7zzwm5qwfcg9zk0p5wznjf2b-nixos-system-tesla-25.11.20260221.afbbf77.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/90rxfyv53yy96sml74m36mzz1fcnq73k-nixos-system-tesla-25.11.20260221.afbbf77
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."tesla".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.73, NixOS, 25.11 (Xantusia), 25.11.20260218.6d41bc2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/j04rrzm49kf2cjp4im0qz9zd4x4agbq0-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493261
