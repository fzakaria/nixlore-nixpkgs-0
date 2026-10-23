From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: isabelle
Date: Fri, 23 Oct 2026 12:03:14 +0000
Message-ID: <577820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577820
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build isabelle on `master`: `nix build --file . isabelle` or `nix-build -A isabelle`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350222208

### Relevant log output

```console
N/A
```

### Additional context

Nothing in the logs from Hydra, on my local box issue is that it fails to solve because of z3.

```
HOL-SMT_Examples: command "boogie_file" running for 21.905s (line 74 of theory "HOL-SMT_Examples.Boogie")
HOL-SMT_Examples: command "boogie_file" running for 23.992s (line 74 of theory "HOL-SMT_Examples.Boogie")
HOL-SMT_Examples: theory HOL-SMT_Examples.Boogie 100% (35.500s cumulated time)
HOL-SMT_Examples: theory HOL-SMT_Examples.SMT_Tests
HOL-SMT_Examples FAILED (see also "isabelle build_log -H Error HOL-SMT_Examples")
...
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 235 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 243 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 198 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 191 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 181 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 176 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 172 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 161 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 156 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 148 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 137 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 129 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 120 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 111 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 107 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 94 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 81 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 74 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 65 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
*** Solver z3: Solver terminated abnormally with error code 126
*** At command "by" (line 26 of "~~/src/HOL/SMT_Examples/SMT_Tests.thy")
Unfinished session(s): HOL-SMT_Examples
```


`jj bisect run --range 26.05..@ -- bash -c 'nix-build -A isabelle'` failed to find a consistent cause which suggest flakiness, but Hydra's builds failing only recently and the z3 error may be hints(?), unsure.

### System metadata

```
fetching path input 'path:/nix/store/czb28i7a1wgf8bhd94yrv6ljlmqv8c03-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/czb28i7a1wgf8bhd94yrv6ljlmqv8c03-source`
```

### Notify maintainers

@sempiternal-aurora @jvanbruegge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577820
