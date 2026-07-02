From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmstudio: fails to build on aarch64-darwin
Date: Thu, 02 Jul 2026 10:43:46 +0000
Message-ID: <537765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537765
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Fails to build:

```log
error: Cannot build '/nix/store/qdrypnki678y37y0yskrjgbs6gdr078h-lmstudio-0.4.15-2.drv'.
       Reason: builder failed with exit code 126.
       Output paths:
         /nix/store/ajqvfyy9hgiw8b9lkd5f3016afmggisr-lmstudio-0.4.15-2
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f5gjmxfqpkdh8qzf16jxz0hyrvqm0v47-LM-Studio-0.4.15-2-arm64.dmg
       > Creating temp directory
       > Mounting DMG file into "/tmp/nix-O16S1SIPLH"
       > /nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 278: /usr/bin/hdiutil: Operation not permitted
       > Copying extracted content into "sourceRoot"
       > cp: cannot stat '/tmp/nix-O16S1SIPLH/LM Studio.app': No such file or directory
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/f5gjmxfqpkdh8qzf16jxz0hyrvqm0v47-LM-Studio-0.4.15-2-arm64.dmg
       > Ejecting temp directory
       > /nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 271: /usr/bin/hdiutil: Operation not permitted
       For full logs, run:
         nix log /nix/store/qdrypnki678y37y0yskrjgbs6gdr078h-lmstudio-0.4.15-2.drv
error: Cannot build '/nix/store/xrigavv81gq8wbpwak5lmny626s418dz-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8vnhvkqwal3nc5c68iclrlxxcad1x3xk-home-manager-applications
error: Cannot build '/nix/store/7mbnq8ldy8p5w8vl91hs0k1sp7r5ik43-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z7z19q6rc3imf46vndfh7py64wkrdvn1-home-manager-fonts
error: Cannot build '/nix/store/66yppybm4wqjrgc3gf230svz9yg8b45v-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lfhkgd97rh99nb5ni9nxi9w9v42q127a-home-manager-path
error: Cannot build '/nix/store/q597wmvd04jrq8j4vdsly141rvksk17y-lmstudio-0.4.15-2-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a1wxsdy63z42hprxb3vdxgrm1sgzbhfl-lmstudio-0.4.15-2-fish-completions
error: Cannot build '/nix/store/9z8ln8gfjxq6xg734rcbh4hsa7ry8aqm-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ddvfr6qxjjijz7sxsdkzz59x282dlscp-man-paths
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/6dzvfdrfxmcg4ax9z81cfz19kpi38znx-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8mniwkwvjnk636k321p4z1dk92b34lb3-activation-script
error: Cannot build '/nix/store/r6b9ci5c1dqym9fvdnylws23irnb5gra-hm_LibraryFonts.homemanagerfontsversion.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zlz21329x3pmvvmxw8i4hqpnib0fa3si-hm_LibraryFonts.homemanagerfontsversion
error: Cannot build '/nix/store/kz47kll6ijfc7scqvm64my1w5b4akab6-home-manager-files.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/78wlyw9i0x66v6qc20wlf3ixjnl90qpa-home-manager-files
error: Cannot build '/nix/store/3d1c95r04bghhff01dwn42gv2hjj275n-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qh7c53ymbizjgf83fr3k137pmglj8xlr-home-manager-generation
error: Cannot build '/nix/store/845yj8b7j1j5p36bbnd1rzxrbvq61ngp-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/smbmd8isd51bx4c3afjqwxdcg9mkx4k4-man-cache
error: Cannot build '/nix/store/hbswq2fpdd7ir35nrl234mh4ws9qmnqi-melizare-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wnhwwyxklr5ah7z4plyf668y49zmh440-melizare-fish-completions
error: Build failed due to failed dependency
```

### Steps to reproduce

```shell
nix-shell -p lmstudio
```

### Expected behaviour

Expected a successful build as the package is marked available for `aarch64-darwin`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`
```

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@crertel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537765
