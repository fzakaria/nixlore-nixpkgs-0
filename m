From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openroad
Date: Mon, 11 May 2026 10:24:43 +0000
Message-ID: <518999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518999
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p openroad`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/328373990

### Relevant log output

```console
-- Installing: /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/include/sta/StaConfig.hh
-- Installing: /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/bin/openroad
installPhase completed in 32 seconds
Running phase: qtOwnPathsHook
Running phase: fixupPhase
wrapping Qt applications in /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/bin /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/sbin /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/libexec /nix/store/c6crd2828s32f670b189a12468zj3gv2-openroad-26Q2/Applications
/nix/store/f95d8majn9hxfb16s2dba5knhar77jhi-wrap-qt5-apps-hook/nix-support/setup-hook: line 89: 33399 Done                       find "$targetDir" ! -type d -executable -print0
     33400 Segmentation fault: 11     | while IFS= read -r -d '' file; do
    isELF "$file" || isMachO "$file" || continue; if [ -h "$file" ]; then
        target="$(readlink -e "$file")"; echo "wrapping $file -> $target"; rm "$file"; makeQtWrapper "$target" "$file";
    else
        if [ -f "$file" ]; then
            echo "wrapping $file"; wrapQtApp "$file";
        fi;
    fi;
done
```

### Additional context

Surfaced in https://github.com/NixOS/nixpkgs/pull/518986

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs-24.11-darwin, nixpkgs-24.11-darwin-24.11-darwin"`
 - nixpkgs: `/nix/store/vamhlqc3jm8xsm4b725klmknzgfri3f3-nixpkgs-24.11-darwin/nixpkgs`

### Notify maintainers

@trepetti @hzeller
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
GitHub: https://github.com/NixOS/nixpkgs/issues/518999
