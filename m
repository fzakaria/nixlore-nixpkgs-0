From: "occasumlux" <occasumlux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli-extensions.containerapp
Date: Mon, 09 Mar 2026 17:32:50 +0000
Message-ID: <498295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498295
X-GitHub-Login: occasumlux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run any command that causes `azure-cli-extensions.containerapp` to build, or include it in your config, like:
```nix
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    (azure-cli.withExtensions [ azure-cli-extensions.containerapp ])
  ];
}
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322100191
https://hydra.nixos.org/build/323734104

### Relevant log output

```console
error: Cannot build '/nix/store/yxa1hlrnrdpbrclfswbg1klyzi9mg248-python3.13-containerapp-1.3.0b2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bmvsaz38wjvanzmgkavkw7y3fdqlpz96-python3.13-containerapp-1.3.0b2
         /nix/store/p5vwkc45lmsj7v8v5sp8sdlj8av2nc3n-python3.13-containerapp-1.3.0b2-dist
       Last 25 log lines:
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing wheel setup hook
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
       > Checking runtime dependencies for containerapp-1.3.0b2-py2.py3-none-any.whl
       >   - kubernetes==24.2.0 not satisfied by version 35.0.0
       >   - kubernetes==24.2.0 not satisfied by version 35.0.0
       For full logs, run:
         nix log /nix/store/yxa1hlrnrdpbrclfswbg1klyzi9mg248-python3.13-containerapp-1.3.0b2.drv
```

### Additional context

Upstream requires `kubernetes==24.2.0`, as seen here: https://github.com/Azure/azure-cli-extensions/blob/e5113744136da402ef171f0bddeec0c2f6514182/src/containerapp/setup.py#L50

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260225.1267bb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/2fmdx1a2b9hkss7i43az0xfslhkd7hm4-source`

Note: I'm using flakes, and pulling `azure-cli` from `unstable`

### Notify maintainers

@giggio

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498295
