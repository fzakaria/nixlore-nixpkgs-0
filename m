From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosmic-initial-setup (cross compilation)
Date: Fri, 28 Nov 2025 13:44:44 +0000
Message-ID: <465948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465948
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#pkgsCross.aarch64-multiplatform.cosmic-initial-setup

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Compiling cosmic-settings-subscriptions v0.1.0 (https://github.com/pop-os/cosmic-settings-subscriptions#f858ca0b)
   Compiling cosmic-initial-setup v0.1.0 (/build/source)
   Compiling eval_project v1.0.0 (/build/source/target/release/build/crabtime/project_cd069b327af8bab2/pid_9921)
warning: constant `SOURCE_CODE` is never used
   --> src/main.rs:190:15
    |
190 | ...   const SOURCE_CODE: &str = "let components : Vec < String > =\n[crabtime :: stringify_if_needed! (50).to_string(), crabtime ::\nstri...
    |             ^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

error: linking with `/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc" "-m64" "/build/rustcCIgJpq/symbols.o" "<51 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysro>
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lEGL: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lxkbcommon: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lX11: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lX11-xcb: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lXcursor: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lXi: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lxcb: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lwayland-client: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lwayland-egl: No such file or directory
          /nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lvulkan: No such file or directory
          collect2: error: ld returned 1 exit status
          

warning: `eval_project` (bin "eval_project") generated 1 warning
error: could not compile `eval_project` (bin "eval_project") due to 1 previous error; 1 warning emitted

error: macros that expand to items must be delimited with braces or followed by a semicolon
  --> src/page/welcome.rs:11:1
   |
11 | #[crabtime::function]
   | ^^^^^^^^^^^^^^^^^^^^^
...
27 | gen_dpi_scale_variables!([50, 75, 100, 125, 150, 175, 200, 225, 250, 275, 300]);
   | ------------------------------------------------------------------------------- in this macro invocation
   |
   = note: this error originates in the attribute macro `crabtime::eval_function` which comes from the expansion of the macro `gen_dpi_scale_variables` (in Nightly builds, run with -Z macro>

error: Compilation of the generated code failed.
  --> src/page/welcome.rs:11:1
   |
11 | #[crabtime::function]
   | ^^^^^^^^^^^^^^^^^^^^^
...
27 | gen_dpi_scale_variables!([50, 75, 100, 125, 150, 175, 200, 225, 250, 275, 300]);
   | ------------------------------------------------------------------------------- in this macro invocation
   |
   = note: this error originates in the attribute macro `crabtime::eval_function` which comes from the expansion of the macro `gen_dpi_scale_variables` (in Nightly builds, run with -Z macro>

error[E0425]: cannot find value `DPI_SCALE_LABELS` in this scope
  --> src/page/welcome.rs:95:17
   |
95 |                 DPI_SCALE_LABELS,
   |                 ^^^^^^^^^^^^^^^^ not found in this scope

warning: use of deprecated function `pwhash::sha256_crypt::hash`: don't use this algorithm for new passwords
   --> src/page/user.rs:357:35
    |
357 |         "SHA256" => sha256_crypt::hash(password_plain).unwrap(),
    |                                   ^^^^
    |
    = note: `#[warn(deprecated)]` on by default

warning: use of deprecated function `pwhash::md5_crypt::hash`: don't use this algorithm for new passwords
   --> src/page/user.rs:358:29
    |
358 |         "MD5" => md5_crypt::hash(password_plain).unwrap(),
    |                             ^^^^

warning: unused variable: `version`
   --> src/page/welcome.rs:139:58
    |
139 |             Message::A11yEvent(AccessibilityEvent::Bound(version)) => {
    |                                                          ^^^^^^^ help: if this is intentional, prefix it with an underscore: `_version`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: unused variable: `inverted`
   --> src/page/welcome.rs:147:67
    |
147 |             Message::A11yEvent(AccessibilityEvent::ScreenFilter { inverted, filter }) => {
    |                                                                   ^^^^^^^^ help: try ignoring the field: `inverted: _`

warning: unused variable: `filter`
   --> src/page/welcome.rs:147:77
    |
147 |             Message::A11yEvent(AccessibilityEvent::ScreenFilter { inverted, filter }) => {
    |                                                                             ^^^^^^ help: try ignoring the field: `filter: _`

warning: unused variable: `code`
   --> src/page/welcome.rs:175:71
    |
175 |             Message::ScaleAdjustResult(ScaleAdjustResult::FailureCode(code)) => {}
    |                                                                       ^^^^ help: if this is intentional, prefix it with an underscore: `_code`

warning: unused variable: `why`
   --> src/page/welcome.rs:177:72
    |
177 |             Message::ScaleAdjustResult(ScaleAdjustResult::SpawnFailure(why)) => {}
    |                                                                        ^^^ help: if this is intentional, prefix it with an underscore: `_why`

warning: unused variable: `hw_address`
   --> src/page/wifi.rs:418:71
    |
418 |                     network_manager::Request::SelectAccessPoint(ssid, hw_address, network_type) => {
    |                                                                       ^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_hw_address`

warning: unused variable: `network_type`
   --> src/page/wifi.rs:418:83
    |
418 |                     network_manager::Request::SelectAccessPoint(ssid, hw_address, network_type) => {
    |                                                                                   ^^^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_network_type`

warning: unused variable: `conn`
   --> src/page/wifi.rs:643:44
    |
643 |             Message::NetworkManagerConnect(conn) => {
    |                                            ^^^^ help: if this is intentional, prefix it with an underscore: `_conn`

For more information about this error, try `rustc --explain E0425`.
warning: `cosmic-initial-setup` (bin "cosmic-initial-setup") generated 10 warnings
error: could not compile `cosmic-initial-setup` (bin "cosmic-initial-setup") due to 3 previous errors; 10 warnings emitted
```
### Additional context

cosmic Beta 7

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`

### Notify maintainers

@NixOS/cosmic
@HeitorAugustoLN
@Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465948
