From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llama-swap on `*-darwin` (failing tests)
Date: Sat, 24 Jan 2026 18:39:38 +0000
Message-ID: <483423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483423
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```console
$ # On macOS:
$ nix-build '<nixpkgs>' -A llama-swap
$ # or:
$ nix --extra-experimental-features 'nix-command flakes' build 'nixpkgs#llama-swap'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

`x86_64`: <https://hydra.nixos.org/build/319471002>; `aarch64`: <https://hydra.nixos.org/build/319470999>

### Relevant log output
```console
[x86_64:]
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/vncwg2x7zwfx207b6qvg5fmjxcwl7xfg-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd/simple-responder
Building subPackage ./cmd/wol-proxy
Building subPackage ./event
Building subPackage ./proxy
Building subPackage ./proxy/config
buildPhase completed in 1 minutes 28 seconds
Running phase: checkPhase
ok      github.com/mostlygeek/llama-swap/event  1.251s
[WARN] metrics skipped, HTTP status=400, path=/test
[WARN] metrics: empty body, recording minimal metrics
[WARN] metrics: invalid JSON in response body path=/test, recording minimal metrics
[WARN] error processing streaming response: no valid JSON data found in stream, path=/test, recording minimal metrics
[WARN] metrics: empty body, recording minimal metrics
[WARN] metrics: decompression failed: gzip: invalid header, path=/test, recording minimal metrics
[WARN] peer beta-peer: model duplicate-model already mapped to another peer, skipping
--- FAIL: TestProcess_ReverseProxyPanicIsHandled (5.59s)
    process_test.go:529: 
                Error Trace:    /nix/var/nix/builds/nix-3721-3793996010/source/proxy/process_test.go:529
                Error:          Expected nil, but got: &errors.errorString{s:"health check timed out after 5s"}
                Test:           TestProcess_ReverseProxyPanicIsHandled
    process_test.go:530: 
                Error Trace:    /nix/var/nix/builds/nix-3721-3793996010/source/proxy/process_test.go:530
                Error:          Not equal: 
                                expected: "ready"
                                actual  : "stopped"
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1,2 +1,2 @@
                                -(proxy.ProcessState) (len=5) "ready"
                                +(proxy.ProcessState) (len=7) "stopped"
                                 
                Test:           TestProcess_ReverseProxyPanicIsHandled
FAIL
FAIL    github.com/mostlygeek/llama-swap/proxy  24.997s
FAIL

[aarch64:]
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/vncwg2x7zwfx207b6qvg5fmjxcwl7xfg-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd/simple-responder
Building subPackage ./cmd/wol-proxy
Building subPackage ./event
Building subPackage ./proxy
Building subPackage ./proxy/config
buildPhase completed in 32 seconds
Running phase: checkPhase
ok      github.com/mostlygeek/llama-swap/event  0.720s
[WARN] metrics skipped, HTTP status=400, path=/test
[WARN] metrics: empty body, recording minimal metrics
[WARN] metrics: invalid JSON in response body path=/test, recording minimal metrics
[WARN] error processing streaming response: no valid JSON data found in stream, path=/test, recording minimal metrics
[WARN] metrics: empty body, recording minimal metrics
[WARN] metrics: decompression failed: gzip: invalid header, path=/test, recording minimal metrics
[WARN] peer beta-peer: model duplicate-model already mapped to another peer, skipping
--- FAIL: TestProcess_AutomaticallyStartsUpstream (5.51s)
    process_test.go:45: 
                Error Trace:    /nix/var/nix/builds/nix-92380-1272113673/source/proxy/process_test.go:45
                Error:          Not equal: 
                                expected: "ready"
                                actual  : "stopped"
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1,2 +1,2 @@
                                -(proxy.ProcessState) (len=5) "ready"
                                +(proxy.ProcessState) (len=7) "stopped"
                                 
                Test:           TestProcess_AutomaticallyStartsUpstream
    process_test.go:47: 
                Error Trace:    /nix/var/nix/builds/nix-92380-1272113673/source/proxy/process_test.go:47
                Error:          Not equal: 
                                expected: 200
                                actual  : 502
                Test:           TestProcess_AutomaticallyStartsUpstream
                Messages:       Expected status code 200, got 502
    process_test.go:48: 
                Error Trace:    /nix/var/nix/builds/nix-92380-1272113673/source/proxy/process_test.go:48
                Error:          "unable to start process: health check timed out after 5s\n" does not contain "testing91931"
                Test:           TestProcess_AutomaticallyStartsUpstream
2026/01/23 01:24:45 httputil: ReverseProxy read error during body copy: unexpected EOF
2026/01/23 01:24:45 suppressing panic for copyResponse error in test; copy error: unexpected EOF
2026/01/23 01:24:46 httputil: ReverseProxy read error during body copy: unexpected EOF
2026/01/23 01:24:46 suppressing panic for copyResponse error in test; copy error: unexpected EOF
FAIL
FAIL    github.com/mostlygeek/llama-swap/proxy  40.996s
FAIL
```
### Additional context

Seems to be a continuation of #449171. According to Hydra, this has been happening since the update to v172.

`llama-swap` has added a new test `TestProcess_ReverseProxyPanicIsHandled` that isn't covered by the existing `skippedTests` list, and which fails in a similar way to those tests on the `x86_64` build.

Meanwhile, the `aarch64` build is now failing on the same tests that previously only had problems on `x86_64`. (At least on Hydra - don't have an Apple Silicon machine to test locally on.)

Planning to make a PR for this shortly.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/6sl3233538qz968mzgy8mxz5rb9damv4-nixpkgs/nixpkgs`

### Notify maintainers

@06kellyjac @podium868909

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483423
