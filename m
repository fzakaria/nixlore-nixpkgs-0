From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flutter.passthru.unwrapped if Git has `withBreakingChanges = true`
Date: Sat, 17 Oct 2026 19:12:05 +0000
Message-ID: <575366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575366
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Check out Nixpkgs at 7fd4004d0511
- Build `flutter.passthru.unwrapped` with overlays adding (a) `withBreakingChanges = true` to the definition of Git, (b) the parts of #573962 and #567405 that are necessary to avoid dependency eval failures but which haven't yet made it from `staging` to `master`:

    ```bash
    overlays=(
        'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }'
        'final: prev: { gitMinimal = final.git.override { withManual = false; osxkeychainSupport = false; pythonSupport = false; perlSupport = false; withpcre2 = false; cargo = final.cargo.override { auditable = false; }; curl = if final.stdenv.hostPlatform.isFreeBSD then final.curlMinimal else final.curl; }; }'
        'final: prev: { pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: { hatch-vcs = pyprev.hatch-vcs.overridePythonAttrs { doCheck = false; }; }) ]; }'
    )
    overlay_list='['
    for overlay in "${overlays[@]}"; do
        overlay_list="$overlay_list ($overlay)"
    done
    overlay_list="$overlay_list ]"
    nix-build -A flutter.passthru.unwrapped --arg overlays "$overlay_list"
    ```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: buildPhase
Initialized empty Git repository in /build/source/.git/
[nixpkgs (root-commit) ab75bef] Initial commit
fatal: failed to resolve HEAD as a valid ref
```

### Additional context

Parent issue for tracking Git v3 breaking changes: #567918

This isn't an immediate problem, but it will need resolving before Nixpkgs can adopt Git v3 with its breaking changes. The problem appears to be the use of `make_deterministic_repo` in the build phase, which hasn't been adapted for Git v3, and I'm not 100% we'll be able to make it work anyway.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ghasbyyjrmlg6sl7v04hiq8n57kcy9a9-source`

### Notify maintainers

* Flutter maintainers: @ericdallo, @RossComputerGuy, @FlafyDev, @hacker1024, @mkg20001
* Git maintainers: @wmertens, @kashw2, @me-and, @philiptaron, @zivarah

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575366
