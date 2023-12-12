From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_6: SIGSEGV on Darwin x86_64
Date: Tue, 12 Dec 2023 10:34:35 +0000
Message-ID: <273745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273745
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to use `bazel_6` from nixos-unstable or nixos-23.11 on x86_64 darwin, crashes with a SIGSEGV.

### Steps To Reproduce

```console
$ nix-shell -I nixpkgs=channel:nixos-23.11 -p bazel_6 --command 'bazel version'
Starting local Bazel server and connecting to it...
INFO: Reading 'startup' options from /nix/store/9xhxqljd4749b32nbf20qkchp1drc4a7-bazel-rc: --server_javabase=/nix/store/wsdrnfbb87g2qfag3g69np6firp6mgys-zulu11.66.15-ca-jdk-11.0.20
INFO: Reading 'startup' options from /Users/runner/work/rules_haskell/rules_haskell/.bazelrc.common: --host_jvm_args=-Djdk.tls.client.protocols=TLSv1.2
Server crashed during startup. Now printing /private/var/tmp/_bazel_runner/d1e3bdaa0c37ce8d00ecff62b05849c3/server/jvm.out
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x0000000000000000, pid=2514, tid=5635
#
# JRE version: OpenJDK Runtime Environment Zulu11.66+15-CA (11.0.20+8) (build 11.0.20+8-LTS)
# Java VM: OpenJDK 64-Bit Server VM Zulu11.66+15-CA (11.0.20+8-LTS, mixed mode, tiered, compressed oops, g1 gc, bsd-amd64)
# Problematic frame:
# C  0x0000000000000000
#
# No core dump will be written. Core dumps have been disabled. To enable core dumping, try "ulimit -c unlimited" before starting Java again
#
# An error report file with more information is saved as:
# /Users/runner/work/rules_haskell/rules_haskell/hs_err_pid2514.log
#
# If you would like to submit a bug report, please visit:
#   http://www.azul.com/support/
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
```

### Expected behavior

No crash.

### Additional context
[java_stacktrace.txt](https://github.com/NixOS/nixpkgs/files/13646943/java_stacktrace.txt)

GitHub Actions CI run: https://github.com/tweag/rules_haskell/actions/runs/7178957152/job/19548198642?pr=2063

Running the x86_64 bazel binary on aarch64 darwin works:
```console
$ /nix/store/x524hsnfw74p91d55c7i1d8dgmz9s8im-bazel-6.4.0/bin/bazel info
WARNING: Running Bazel server needs to be killed, because the startup options are different.
Starting local Bazel server and connecting to it...
bazel-bin: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/execroot/rules_haskell/bazel-out/darwin-fastbuild/bin
bazel-genfiles: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/execroot/rules_haskell/bazel-out/darwin-fastbuild/bin
bazel-testlogs: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/execroot/rules_haskell/bazel-out/darwin-fastbuild/testlogs
character-encoding: file.encoding = ISO-8859-1, defaultCharset = ISO-8859-1
command_log: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/command.log
committed-heap-size: 342MB
execution_root: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/execroot/rules_haskell
gc-count: 6
gc-time: 81ms
install_base: /var/tmp/_bazel_claudio/install/cd2c210472e7996ec15d2a8e1f15308e
java-home: /nix/store/wsdrnfbb87g2qfag3g69np6firp6mgys-zulu11.66.15-ca-jdk-11.0.20/zulu-11.jdk/Contents/Home
java-runtime: OpenJDK Runtime Environment (build 11.0.20+8-LTS) by Azul Systems, Inc.
java-vm: OpenJDK 64-Bit Server VM (build 11.0.20+8-LTS, mixed mode) by Azul Systems, Inc.
max-heap-size: 4294MB
output_base: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89
output_path: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/execroot/rules_haskell/bazel-out
package_path: %workspace%
release: release 6.4.0- (@non-git)
repository_cache: /var/tmp/_bazel_claudio/cache/repos/v1
server_log: /private/var/tmp/_bazel_claudio/afceb7d1cdeddc94d64e34c0a088ac89/java.log.build02.claudio.log.java.20231212-113144.91983
server_pid: 91983
used-heap-size: 89MB
workspace: /Users/claudio/rules_haskell
```

Also, using the `macos-latest` (`macos-12` at the time of this writing) Github action runner, instead of `macos-11` does NOT crash.

### Notify maintainers

@NixOS/bazel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273745
