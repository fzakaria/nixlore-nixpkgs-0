From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube: installs $out/bin/kubectl symlink, breaking buildEnv when kubectl is also installed
Date: Wed, 12 Aug 2026 11:56:51 +0000
Message-ID: <551845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551845
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Since PR #536566, the minikube package's installPhase runs `ln -sv $out/bin/minikube $out/bin/kubectl`. Installing both `minikube` and `kubectl` into the same `pkgs.buildEnv`.

This combination is common: kubectl is a standalone package, while minikube ships its own copy for the `minikube kubectl` subcommand.

### Steps to reproduce

 1. Create a home-manager (or NixOS) configuration that installs both packages, e.g.:
```nix
home.packages = with pkgs; [ kubectl minikube ];
```
 2. Build or switch the configuration:
```console
nix run '.#darwin' -- switch
```
 3. The pkgs.buildEnv step fails with the conflicting-subpath error above.

### Expected behaviour

The build succeeds and both packages are available. Since users installing `kubectl` separately have no need for minikube's copy, the symlink should be opt-in via a package argument, e.g. `withKubectl ? true` (mirroring the existing `withQemu` argument), allowing `minikube.override { withKubectl = false; }`.

Workaround until fixed:

 ```nix
   minikube.overrideAttrs (old: {
     postInstall = (old.postInstall or "") + ''
       rm -f $out/bin/kubectl
     '';
   })
 ```

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/cz4pkriq4irzizk5lmak99khvkrq5j20-home-manager-path.drv'.
       Reason: builder failed with exit code 25.
       Output paths:
         /nix/store/vmq9fwydkplniy36fzfjr5c472svid4k-home-manager-path
       Last 6 log lines:
       > structuredAttrs is enabled
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/iphqpv6nkd58dwry781qf66hwfrbnr8c-minikube-1.38.1/bin/kubectl' and
       >   `/nix/store/3qb9nx5p60da5mxgpqykdgmr5yy63b25-kubectl-1.36.3/bin/kubectl'
       > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
       > hint: `pkgs.nix-diff` can be used to compare derivations
       For full logs, run:
         nix log /nix/store/cz4pkriq4irzizk5lmak99khvkrq5j20-home-manager-path.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.20.0) 2.34.6`
 - nixpkgs: `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source`

### Notify maintainers

@vdemeester @AtkinsChang @Chili-Man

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551845
