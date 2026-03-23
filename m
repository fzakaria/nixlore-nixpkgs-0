From: "eh8" <eh8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli-extensions.k8s-extension: fails to build on amd64
Date: Mon, 23 Mar 2026 10:27:57 +0000
Message-ID: <502503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502503
X-GitHub-Login: eh8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Package fails to build, see log below:

```
error: Cannot build '/nix/store/cff5vng500rmn5jm3x753a2fqhhx0g47-python3.13-k8s-extension-1.7.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6lvpdxahnbwg2h36rhhin4nqvl42jxz1-python3.13-k8s-extension-1.7.0
         /nix/store/77a6v93lx3f1aslnl83zqib3qf3qk3fg-python3.13-k8s-extension-1.7.0-dist
       Last 25 log lines:
       > Using wheelUnpackPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > Executing wheelUnpackPhase
       > Finished executing wheelUnpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for k8s_extension-1.7.0-py3-none-any.whl
       >   - kubernetes==24.2.0 not satisfied by version 35.0.0
       >   - oras==0.2.25 not satisfied by version 0.2.41
       >   - kubernetes==24.2.0 not satisfied by version 35.0.0
       >   - oras==0.2.25 not satisfied by version 0.2.41
       For full logs, run:
         nix log /nix/store/cff5vng500rmn5jm3x753a2fqhhx0g47-python3.13-k8s-extension-1.7.0.drv
error: Cannot build '/nix/store/irz3zdf0rcb0jvmmbm87b1r32h38bih9-azure-cli-extensions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/50hq7jyskzxd2zh88glk68crdrl8f203-azure-cli-extensions
```

### Steps to reproduce

Create config with `k8s-extension` listed:

```
  {
    pkgs,
    inputs,
    ...
  }: let
    pkgs-unstable = import inputs.nixpkgs-unstable {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  in {
    environment.systemPackages = with pkgs; [
      (pkgs-unstable.azure-cli.withExtensions [
        pkgs-unstable.azure-cli.extensions.k8s-extension
      ])
    ];
  }
```

### Expected behaviour

Package installed successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502503
