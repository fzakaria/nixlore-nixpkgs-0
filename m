From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: SearXNG
Date: Sun, 25 Jan 2026 11:21:53 +0000
Message-ID: <483615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483615
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Enable service (`services.searx.enable = true;`) and configure
2. Rebuild system using `nixos-rebuild boot --flake .#<name> --sudo`
3. Build fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320104347

### Relevant log output
```console
error: Cannot build '/nix/store/pb2z22r4k9p7sbk7r61mnsmp84i73k8s-searxng-0-unstable-2026-01-11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6bayhg87a5787s0fgvbvxbq0ll6ilkbv-searxng-0-unstable-2026-01-11-dist
         /nix/store/wfav67682f28cs80ly9jh4a1m18ih23l-searxng-0-unstable-2026-01-11
       Last 25 log lines:
       > 2026-01-25 11:12:25,770 INFO:wheel: adding 'searx/translations/vi/LC_MESSAGES/messages.mo'
       > 2026-01-25 11:12:25,772 INFO:wheel: adding 'searx/translations/vi/LC_MESSAGES/messages.po'
       > 2026-01-25 11:12:25,774 INFO:wheel: adding 'searx/translations/zh_Hans_CN/LC_MESSAGES/messages.mo'
       > 2026-01-25 11:12:25,776 INFO:wheel: adding 'searx/translations/zh_Hans_CN/LC_MESSAGES/messages.po'
       > 2026-01-25 11:12:25,777 INFO:wheel: adding 'searx/translations/zh_Hant_TW/LC_MESSAGES/messages.mo'
       > 2026-01-25 11:12:25,779 INFO:wheel: adding 'searx/translations/zh_Hant_TW/LC_MESSAGES/messages.po'
       > 2026-01-25 11:12:25,780 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/licenses/AUTHORS.rst'
       > 2026-01-25 11:12:25,782 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/licenses/LICENSE'
       > 2026-01-25 11:12:25,783 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/METADATA'
       > 2026-01-25 11:12:25,783 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/WHEEL'
       > 2026-01-25 11:12:25,783 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/entry_points.txt'
       > 2026-01-25 11:12:25,783 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/top_level.txt'
       > 2026-01-25 11:12:25,788 INFO:wheel: adding 'searxng-2026.1.11+cf74e1d9.dist-info/RECORD'
       > 2026-01-25 11:12:25,790 INFO:root: removing build/bdist.linux-x86_64/wheel
       > Successfully built searxng-2026.1.11+cf74e1d9-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/searxng-2026.1.11+cf74e1d9...OK
       > Repacking wheel as ./searxng-2026.1.11+cf74e1d9-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for searxng-2026.1.11+cf74e1d9-py3-none-any.whl
       >   - markdown-it-py==3.0.0 not satisfied by version 4.0.0
       For full logs, run:
         nix log /nix/store/pb2z22r4k9p7sbk7r61mnsmp84i73k8s-searxng-0-unstable-2026-01-11.drv
error: Cannot build '/nix/store/whdga7ymhnihw4msfi3hhlz5vm2cm4sd-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/03xz2f15phlqr86f1iz1ascgk8lixh7r-system-path
error: Cannot build '/nix/store/mfvq4p8k2fx3pg83ysdnz41dza8qpm5z-unit-searx.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/15dx2lqvcs7vsdzrpn3j1hca1bx60dd3-unit-searx.service
error: Cannot build '/nix/store/28x94mcqpjr018n2ggv7prndw5xq65cm-nixos-system-blizzard-26.05.20260123.c5296fd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/id6v7sk2xky2xxg3p72g014kc7pya6a2-nixos-system-blizzard-26.05.20260123.c5296fd
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."blizzard".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 26.05 (Yarara), 26.05.20260120.80e4adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/nwl155y14v16b74j1fbc61ryq2dbk5hg-source`

### Notify maintainers

@SuperSandro2000
@999eagle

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483615
