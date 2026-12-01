From: "jbms" <jbms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvisor: 20261116.0 fails to start containers due to missing sidecar binaries in bin/gvisor-bin/
Date: Tue, 01 Dec 2026 23:43:53 +0000
Message-ID: <596344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596344
X-GitHub-Login: jbms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Since PR #591592 (`gvisor: 20260406.0 -> 20261116.0`, commit `559d8898c3`), `pkgs.gvisor` fails to create/start any container because `runsc` cannot find its required sidecar binaries under `$out/bin/gvisor-bin/`.

Between `20260406.0` and `20261116.0`, upstream gVisor split `runsc` into `runsc` plus 7 mandatory sidecar binaries located next to the `runsc` executable in `gvisor-bin/` (defined in `runsc/gvisorbinaries/gvisorbinaries.go`), and removed the embedded sidecar fallback (`runsc/config/flags_graveyard.go`). `pkgs/by-name/gv/gvisor/package.nix` still only builds `subPackages = [ "runsc" "shim" ];`, so `bin/gvisor-bin/` does not exist in the package output.

(PR #591592's automated bot check noted `A test defined in passthru.tests did not pass`, which corresponds to `nixosTests.gvisor` failing for this reason.)

AI disclosure: Google Gemini 4 Neon was used to diagnose this issue.

### Steps to reproduce

1. Run `nixosTests.gvisor`:
   ```sh
   nix build github:NixOS/nixpkgs/e713fda5ec9fad59317d86214b1ee646a11896ea#nixosTests.gvisor
   ```
2. Or start any container via Podman with `--runtime=runsc` using `pkgs.gvisor` (20261116.0), e.g.:
   ```sh
   podman run --rm --runtime=runsc alpine echo hello
   ```
3. Or inspect `$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/e713fda5ec9fad59317d86214b1ee646a11896ea#gvisor)/bin` and observe that `gvisor-bin/` is absent.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/e713fda5ec9fad59317d86214b1ee646a11896ea";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.gvisor;
      checks.${system}.gvisor = pkgs.nixosTests.gvisor;
    };
}
```

### Expected behaviour

`pkgs.gvisor` builds and installs all required sidecar binaries into `$out/bin/gvisor-bin/`, `runsc` starts containers cleanly, and `nixosTests.gvisor` passes.

### Screenshots

_No response_

### Relevant log output

```console
Error: runsc: creating container: cannot create sandbox: cannot create sandbox process: sidecar "gvisor_sentry" not usable: stat /nix/store/a5wk5k4rzmf5sm5mqcbwg4yy9qky27sf-gvisor-20261116.0/bin/gvisor-bin/gvisor_sentry: no such file or directory: OCI runtime attempted to invoke a command that was not found
```

### Additional context

Per `README.md` on the gVisor `go` branch and `runsc/gvisorbinaries/gvisorbinaries.go` (`var All`), a standard installation requires 7 sidecar binaries under `$out/bin/gvisor-bin/` (note that `runsc` resolves `gvisor-bin/` relative to `/proc/self/exe`, i.e., `.runsc-wrapped` inside `$out/bin/`):

- 4 Go sidecars (`CGO_ENABLED=0`, in the same Go module; no `vendorHash` change required):
  - `runsc/cmd/sentry` -> `$out/bin/gvisor-bin/gvisor_sentry`
  - `runsc/cmd/metricserver` -> `$out/bin/gvisor-bin/runsc-metric-server`
  - `runsc/checkpointgofer` -> `$out/bin/gvisor-bin/checkpointgofer`
  - `runsc/cmd/netgofer` -> `$out/bin/gvisor-bin/runsc-netgofer`
- 3 freestanding static C sidecars (no libc; flags from their upstream `BUILD` files on `master`, requiring `hardeningDisable` so cc-wrapper doesn't inject PIE / stack-protector):
  - `runsc/prewarmer/prewarmer.c` -> `$out/bin/gvisor-bin/gvisor-sentry-prewarmer`
  - `runsc/fdparking/fdparking.c` -> `$out/bin/gvisor-bin/runsc-fd-parking`
  - `runsc/procumounter/procumounter.c` -> `$out/bin/gvisor-bin/gvisor-proc-umounter`

It is also helpful to set `-X gvisor.dev/gvisor/runsc/version.version=release-${version}` in `ldflags` so `runsc` and its Go sidecars report matching release versions for `GVISOR_ENFORCE_RELEASE`.

The following `overrideAttrs` builds all 7 sidecars cleanly and fixes container startup under Podman (`--runtime=runsc`):

```nix
pkgs.gvisor.overrideAttrs (old: {
  hardeningDisable = (old.hardeningDisable or [ ]) ++ [ "all" ];

  ldflags = (old.ldflags or [ ]) ++ [
    "-X gvisor.dev/gvisor/runsc/version.version=release-${old.version}"
  ];

  subPackages = lib.unique (
    (old.subPackages or [ ])
    ++ [
      "runsc/cmd/sentry"
      "runsc/cmd/metricserver"
      "runsc/checkpointgofer"
      "runsc/cmd/netgofer"
    ]
  );

  postInstall = (old.postInstall or "") + ''
    mkdir -p $out/bin/gvisor-bin

    mv $out/bin/sentry $out/bin/gvisor-bin/gvisor_sentry
    mv $out/bin/metricserver $out/bin/gvisor-bin/runsc-metric-server
    mv $out/bin/checkpointgofer $out/bin/gvisor-bin/checkpointgofer
    mv $out/bin/netgofer $out/bin/gvisor-bin/runsc-netgofer

    cSidecarFlags=(
      -Os
      -fno-pie
      -no-pie
      -ffreestanding
      -fno-sanitize=all
      -fno-stack-protector
      -fno-asynchronous-unwind-tables
      -fno-unwind-tables
      -static
      -nostdlib
      -nostartfiles
      -Wl,--build-id=none
      -Wl,--gc-sections
      -Wl,-s
      -Wl,-n
    )
    $CC "''${cSidecarFlags[@]}" -o $out/bin/gvisor-bin/gvisor-sentry-prewarmer runsc/prewarmer/prewarmer.c
    $CC "''${cSidecarFlags[@]}" -o $out/bin/gvisor-bin/runsc-fd-parking runsc/fdparking/fdparking.c
    $CC "''${cSidecarFlags[@]}" -o $out/bin/gvisor-bin/gvisor-proc-umounter runsc/procumounter/procumounter.c
  '';
})
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@gpl 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596344
