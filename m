From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure for apps depending on microsoft.netcore.dotnetapphost (naps2, qbittorrent-cli, others?)
Date: Wed, 21 Oct 2026 04:25:00 +0000
Message-ID: <576678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576678
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try building various packages:
* qbittorrent-cli: `nix build "github:NixOS/nixpkgs?rev=4fbdc60e9faa66dc0d098650edc94720e040fcd8#qbittorrent-cli"`
* naps2: `nix build "github:NixOS/nixpkgs?rev=4fbdc60e9faa66dc0d098650edc94720e040fcd8#naps2"`
* Probably others?

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349493000; https://hydra.nixos.org/build/349593364

### Relevant log output

#### qbittorent-cli
```console
error: Cannot build '/nix/store/2gnqccr70zb0x91sdway0gq77hqs387h-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30.drv'.
       Reason: builder failed with exit code 134.
       Output paths:
         /nix/store/xpl3af211iqcdbmsl5w6z787f0x6d9y1-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30
       Last 13 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > Patching package runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30
       > Patchelfing runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30/runtimes/linux-x64/native/apphost as runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30/runtimes/linux-x64/native/apphost.46.nix-patched
       > patchelf: patchelf.cc:547: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Nhdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Versym, Elf_Verdef, Elf_Verdaux, Elf_Verneed, Elf_Vernaux, Elf_Rel, Elf_Rela, ElfClass>::shiftFile(unsigned int, size_t, size_t) [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Nhdr = Elf64_Nhdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym; Elf_Versym = short unsigned int; Elf_Verdef = Elf64_Verdef; Elf_Verdaux = Elf64_Verdaux; Elf_Verneed = Elf64_Verneed; Elf_Vernaux = Elf64_Vernaux; Elf_Rel = Elf64_Rel; Elf_Rela = Elf64_Rela; unsigned int ElfClass = 64; size_t = long unsigned int]: Assertion `splitIndex == -1' failed.
       > /nix/store/0rml0s5c4f89a18k6k25ha38ay9xn04a-patch-nupkgs/bin/patch-nupkgs: line 14:    53 Aborted                    (core dumped) /nix/store/dl38pix4jvabi5smb9wywhp6pimmpva6-patchelf-0.19.2/bin/patchelf --add-rpath "/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib:/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/p9i1b7jgfj4fl5bx557jnwbdsafl434i-curl-8.22.0/lib:/nix/store/9wwqcw8hr8z47avkdcigdyhclkq62f0a-icu4c-78.3/lib:/nix/store/ikv3piky8wgm9ia0yfb9hi7hmky36z4y-libunwind-1.8.3/lib:/nix/store/zsvigijjqf64yym31xg8y8ab37q1bdkg-util-linux-minimal-2.42.4-lib/lib:/nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib:/nix/store/h65g4h1zh6gcsqr6wig86clsyqa5wrzm-lttng-ust-2.12.2/lib" "$tmp"
       For full logs, run:
         nix log /nix/store/2gnqccr70zb0x91sdway0gq77hqs387h-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30.drv
```
#### naps2
```console
error: Cannot build '/nix/store/2gnqccr70zb0x91sdway0gq77hqs387h-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30.drv'.
       Reason: builder failed with exit code 134.
       Output paths:
         /nix/store/xpl3af211iqcdbmsl5w6z787f0x6d9y1-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30
       Last 13 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > Patching package runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30
       > Patchelfing runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30/runtimes/linux-x64/native/apphost as runtime.linux-x64.microsoft.netcore.dotnetapphost/2.1.30/runtimes/linux-x64/native/apphost.46.nix-patched
       > patchelf: patchelf.cc:547: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Nhdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Versym, Elf_Verdef, Elf_Verdaux, Elf_Verneed, Elf_Vernaux, Elf_Rel, Elf_Rela, ElfClass>::shiftFile(unsigned int, size_t, size_t) [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Nhdr = Elf64_Nhdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym; Elf_Versym = short unsigned int; Elf_Verdef = Elf64_Verdef; Elf_Verdaux = Elf64_Verdaux; Elf_Verneed = Elf64_Verneed; Elf_Vernaux = Elf64_Vernaux; Elf_Rel = Elf64_Rel; Elf_Rela = Elf64_Rela; unsigned int ElfClass = 64; size_t = long unsigned int]: Assertion `splitIndex == -1' failed.
       > /nix/store/0rml0s5c4f89a18k6k25ha38ay9xn04a-patch-nupkgs/bin/patch-nupkgs: line 14:    53 Aborted                    (core dumped) /nix/store/dl38pix4jvabi5smb9wywhp6pimmpva6-patchelf-0.19.2/bin/patchelf --add-rpath "/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib:/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib:/nix/store/p9i1b7jgfj4fl5bx557jnwbdsafl434i-curl-8.22.0/lib:/nix/store/9wwqcw8hr8z47avkdcigdyhclkq62f0a-icu4c-78.3/lib:/nix/store/ikv3piky8wgm9ia0yfb9hi7hmky36z4y-libunwind-1.8.3/lib:/nix/store/zsvigijjqf64yym31xg8y8ab37q1bdkg-util-linux-minimal-2.42.4-lib/lib:/nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib:/nix/store/h65g4h1zh6gcsqr6wig86clsyqa5wrzm-lttng-ust-2.12.2/lib" "$tmp"
       For full logs, run:
         nix log /nix/store/2gnqccr70zb0x91sdway0gq77hqs387h-runtime.linux-x64.Microsoft.NETCore.DotNetAppHost-2.1.30.drv
error: Cannot build '/nix/store/q35z8lk2729s87cfd3vhz48jhnbihwm8-naps2-8.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cd1dnrb8gz80cgxrg8ifzdnb1kqg8mxc-naps2-8.3.2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261016.f20cd90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/bad1m36njkzkk7k0b4n6nh5806l5hz9g-glw7ngr0dwbp3al07rdlqkrbas7w3a02-source`

### Notify maintainers

@NixOS/dotnet, @eliandoran (for naps2), @pta2002 (for qbittorent-cli)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576678
