From: "Binkersss" <Binkersss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlc: fails to fetch tarball from Intel
Date: Thu, 05 Nov 2026 20:04:35 +0000
Message-ID: <583765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583765
X-GitHub-Login: Binkersss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

There is some issue with the mirror that the mlc package fetches from. Simply, it 403s on request. I have confirmed that this url works: https://downloadmirror.intel.com/926327/mlc_v3.13.tgz. I can open a PR with that fix, but I am not familar with the process of committing to nixpkgs.

### Steps to reproduce

The simplest way to repoduce is to run `nix build` on the package. This is given in the minimal reproducer.

### Minimal reproducer

```nix
NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#mlc
```

### Expected behaviour

The builder will fail because the request will 403.

### Screenshots

_No response_

### Relevant log output

```console
ok master* % NIXPKGS_ALLOW_UNFREENIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#mlc
warning: Nix search path entry '/home/binkd/.nix-defexpr/channels' does not exist, ignoring
error: Cannot build '/nix/store/0vxnrvm7h3r0b09aa1fkqkqkwrlp7d0s-mlc_v3.9a.tgz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hrdlh8ys74rabsmgj2fqrvyzmzsxjjiv-mlc_v3.9a.tgz
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://downloadmirror.intel.com/736634/mlc_v3.9a.tgz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download mlc_v3.9a.tgz from any mirror
       For full logs, run:
         nix-store -l /nix/store/0vxnrvm7h3r0b09aa1fkqkqkwrlp7d0s-mlc_v3.9a.tgz.drv
error: Cannot build '/nix/store/pk2q9gl7kgjz5ag22zg778yqmw0v99wl-mlc-3.9a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/any9vcg8ymm1fxp3rbnwif3zkgwkf6s1-mlc-3.9a
```

### Additional context

_No response_

### System metadata

bad master* % nix shell nixpkgs#ninix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60_1, Void, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `not foun

### Notify maintainers

@basvandijk 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583765
