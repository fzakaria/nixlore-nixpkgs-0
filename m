From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovide
Date: Thu, 05 Nov 2026 13:41:53 +0000
Message-ID: <583616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583616
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build `pkgs.neovide` on current `nixos-unstable-small` (tested on ae2b13d55ef7c751d16ebc990d2338c8044003e5)

```
nix build --no-link --print-out-paths "github:nixos/nixpkgs/ae2b13d55ef7c751d16ebc990d2338c8044003e5#neovide"
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352041437

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/nmzk60vkiramncl0awjcmj6q0pi4r8wd-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
Traceback (most recent call last):
  File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vend>
    main()
    ~~~~^^
  File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vend>
    subcommand_func()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vend>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_>
                                     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^>
  File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vend>
    cargo_lock_toml = load_toml(lockfile_path)
  File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vend>
    with open(path, "rb") as f:
         ~~~~^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
```

### Additional context

The build failure happens with the vendored Cargo deps (`/nix/store/fwnbbl6hvjrpj5iqycmw5gf4sfmmjl3i-neovide-0.17.1-vendor-staging.drv`).  Hydra seems to fail at fetching the source (see job linked above), not sure what's going on there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260920.41f451c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/hycp3mccgiwzw05ailyacjixmc3qn3li-source`

### Notify maintainers

@ck3d @caverav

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583616
