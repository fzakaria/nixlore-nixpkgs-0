From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sdrplay
Date: Tue, 18 Aug 2026 02:49:13 +0000
Message-ID: <553784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553784
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```nix shell nixpkgs#sdrplay```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
: Cannot build '/nix/store/whb6wvlc6g9bgpi7a685x9pp6w0v6rb1-SDRplay_RSP_API-Linux-3.15.1.run.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8a3xkb0c824i5gj38bbbwwbgczqqp08r-SDRplay_RSP_API-Linux-3.15.1.run
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-3.15.1.run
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
       > error: cannot download SDRplay_RSP_API-Linux-3.15.1.run from any mirror
       For full logs, run:
         nix log /nix/store/whb6wvlc6g9bgpi7a685x9pp6w0v6rb1-SDRplay_RSP_API-Linux-3.15.1.run.drv
error: Cannot build '/nix/store/wndlpjlccf9gb6f3da9r7bsnx60m6i4z-sdrplay-3.15.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d0ncc5n5l1wshh1z3la953p66hhwcjhg-sdrplay-3.15.1
```

### Additional context

Upstream has changed their website a lot, and the file hosting is no longer at the path the .nix file expects. They appear to be gating the file download as well.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`

### Notify maintainers

@pmenke @zaninime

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553784
