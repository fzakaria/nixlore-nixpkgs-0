From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.doctest
Date: Sun, 11 Jan 2026 00:47:13 +0000
Message-ID: <478885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478885
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs#pkgsLLVM.doctest`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
...skipping...
      |                                 ^
/build/source/examples/all_features/reporters_and_listeners.cpp:66:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   66 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:56:52: note: thread warning in function 'log_assert'
   56 |     void log_assert(const AssertData& in) override {
      |                                                    ^
/build/source/examples/all_features/reporters_and_listeners.cpp:73:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   73 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:71:58: note: thread warning in function 'log_message'
   71 |     void log_message(const MessageData& /*in*/) override {
      |                                                          ^
4 errors generated.
make[2]: *** [examples/all_features/CMakeFiles/no_multithreading.dir/build.make:163: examples/all_features/CMakeFiles/no_multithreading.dir/reporters_and_listeners.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 34%] Building CXX object examples/all_features/CMakeFiles/disabled.dir/templated_test_cases.cpp.o
/build/source/examples/all_features/reporters_and_listeners.cpp:49:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   49 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:48:65: note: thread warning in function 'subcase_start'
   48 |     void subcase_start(const SubcaseSignature& /*in*/) override {
      |                                                                 ^
/build/source/examples/all_features/reporters_and_listeners.cpp:53:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   53 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:52:33: note: thread warning in function 'subcase_end'
   52 |     void subcase_end() override {
      |                                 ^
/build/source/examples/all_features/reporters_and_listeners.cpp:66:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   66 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:56:52: note: thread warning in function 'log_assert'
   56 |     void log_assert(const AssertData& in) override {
      |                                                    ^
/build/source/examples/all_features/reporters_and_listeners.cpp:73:37: error: acquiring mutex 'mutex' requires negative capability '!mutex' [-Werror,-Wthread-safety-negative]
   73 |         std::lock_guard<std::mutex> lock(mutex);
      |                                     ^
/build/source/examples/all_features/reporters_and_listeners.cpp:71:58: note: thread warning in function 'log_message'
   71 |     void log_message(comake[1]: *** [CMakeFiles/Makefile2:424: examples/all_features/CMakeFiles/no_multi_lane_atomics.dir/all] Error 2
nst MessageData& /*in*/) override {
      |                                                          ^
[ 34%] Building CXX object examples/all_features/CMakeFiles/disabled.dir/test_cases_and_suites.cpp.o
4 errors generated.
make[2]: *** [examples/all_features/CMakeFiles/disabled.dir/build.make:163: examples/all_features/CMakeFiles/disabled.dir/reporters_and_listeners.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:456: examples/all_features/CMakeFiles/disabled.dir/all] Error 2
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:392: examples/all_features/CMakeFiles/no_multithreading.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05.20260110.aef8bcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5pas18556k2pym0hm5x8pr3y96xcqyhq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478885
