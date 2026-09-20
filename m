From: "Evanev7" <Evanev7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: missing procps causes persistent workers to be repeatedly destroyed
Date: Sun, 20 Sep 2026 15:45:41 +0000
Message-ID: <565271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565271
X-GitHub-Login: Evanev7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

bazel (bazel_9 is what i'm using) uses ps to track memory state of concurrent workers. its not terminal but it massively harms large build performance.

the Bazel package’s [runtime tool list](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/bazel_9/package.nix#L39) omits procps. the corresponding [upstream worker-status logic](https://github.com/bazelbuild/bazel/blob/9.1.1/src/main/java/com/google/devtools/build/lib/worker/WorkerProcessMetricsCollector.java#L151) is very clear on why this occurs.

### Steps to reproduce

1. Use bazel_9 in a sandboxed Nix derivation’s nativeBuildInputs, without procps.
2. Build a target using persistent workers. I encountered this compiling IntelliJ Community.
3. Inspect Bazel’s java.log: it repeatedly reports Cannot run program "ps", followed by worker destruction with KILLED_UNKNOWN.

i can provide a more precise repro or my original derivation if desired.

### Expected behaviour

bazel should be able to manage many workers in its default build environment.

### Screenshots

_No response_

### Relevant log output

```console
[com.google.devtools.build.lib.metrics.PsInfoCollector.collectDataFromPs]
Error while executing command ps
java.io.IOException: Cannot run program "ps":
Exec failed, error: 2 (No such file or directory)
```

### Additional context

_No response_

### System metadata

- NixOS, x86_64-linux, Nix sandbox enabled
- nixos-unstable, pinned to 83199d0d373dd3ac2b9a1996b1d0263f76ab7a4c
- bazel_9, version 9.1.1
- Custom derivation using Bazel in nativeBuildInputs

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565271
