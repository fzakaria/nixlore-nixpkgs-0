From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opentabletdriver: OpenTabletDriver's systemd service starts the service in an invalid state on Wayland
Date: Sat, 18 Jul 2026 02:16:27 +0000
Message-ID: <543101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543101
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The NixOS OTD Daemon segfaults the moment you plug a tablet in, restarts on the 100ms on-fail loop, and then works.

The full details of the bug are on OTD's bug tracker here https://github.com/OpenTabletDriver/OpenTabletDriver/issues/4885, and the issue is caused by a combination of environment variable tracking leading to a segfault. I've tracked this down to the fact that OTD's daemon starts up before the wayland graphical session sets the WAYLAND_DISPLAY variable.

Upstream OTD has already (kind of) fixed this by updating the modules to use ConditionEnvironment triggers on `DISPLAY`/`WAYLAND_DISPLAY`, but this is insufficient for our use case as we'll fail to trigger these even so because this is only triggered once the graphical session has finished start up.

### Steps to reproduce

Set:

```nix
{
  # ...configuration.nix...
  hardware.opentabletdriver.enable = true;
  # ...
}
```

To true with a wayland-enabled NixOS system, plug in a tablet, and reboot.

### Expected behaviour

Doesn't segfault.

### Screenshots

Nothing really to screenshot here, the journalctl logs above should be sufficient.

### Relevant log output

```console
Relevant segfault information ([more detailed on the upstream bug](https://github.com/OpenTabletDriver/OpenTabletDriver/issues/4885))


Jun 15 12:52:10 seafoam otd-daemon[2371]: [Detect:Debug]        Searching for tablet 'XP-Pen Star G960S'
Jun 15 12:52:10 seafoam otd-daemon[2371]: [Settings:Debug]        Using OpenTabletDriver application data directory: /home/crystal/.config/OpenTabletDriver
Jun 15 12:52:10 seafoam otd-daemon[2371]: [Display:Warning]        Neither Wayland nor X11 were detected, defaulting to X11.
Jun 15 12:57:55 seafoam systemd-coredump[5262]: [🡕] Process 5251 (OpenTabletDrive) of user 1000 dumped core.

                                                Module liburcu-common.so.8 without build-id.
                                                Module libatomic.so.1 without build-id.
                                                Module liburcu-cds.so.8 without build-id.
                                                Module liburcu-bp.so.8 without build-id.
                                                Module libnuma.so.1 without build-id.
                                                Module liblttng-ust-tracepoint.so.0 without build-id.
                                                Module liblttng-ust.so.0 without build-id.
                                                Module libicudata.so.76 without build-id.
                                                Module libkeyutils.so.1 without build-id.
                                                Module libkrb5support.so.0 without build-id.
                                                Module libcom_err.so.3 without build-id.
                                                Module libk5crypto.so.3 without build-id.
                                                Module libkrb5.so.3 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module libicuuc.so without build-id.
                                                Module libicui18n.so without build-id.
                                                Module libgssapi_krb5.so without build-id.
                                                Stack trace of thread 5251:
                                                #0  0x0000735e5769fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                                #1  0x0000735e5764265e raise (libc.so.6 + 0x4265e)
                                                #2  0x0000735e57629350 abort (libc.so.6 + 0x29350)
                                                #3  0x0000735e54ae0597 PROCAbort (libcoreclr.so + 0x4e0597)
                                                #4  0x0000735e54ae049c TerminateProcess (libcoreclr.so + 0x4e049c)
                                                #5  0x0000735e548a2a6e _Z27UnwindManagedExceptionPass1R16PAL_SEHExceptionP8_CONTEXT (libcoreclr.so + 0x2a2a6e)
                                                #6  0x0000735e548a2acb _Z24DispatchManagedExceptionR16PAL_SEHExceptionb (libcoreclr.so + 0x2a2acb)
                                                #7  0x0000735e5480407c _Z10IL_Rethrowv (libcoreclr.so + 0x20407c)
                                                #8  0x0000735dd655714e n/a (n/a + 0x0)
                                                #9  0x0000735dd6556c2a n/a (n/a + 0x0)
                                                #10 0x0000735dd6321b95 n/a (n/a + 0x0)
                                                #11 0x0000735dd6321967 n/a (n/a + 0x0)
                                                #12 0x0000735e549690a7 CallDescrWorkerInternal (libcoreclr.so + 0x3690a7)
                                                #13 0x0000735e5479cd9f _ZN18MethodDescCallSite16CallTargetWorkerEPKmPmi (libcoreclr.so + 0x19cd9f)
                                                #14 0x0000735e5467c914 _Z7RunMainP10MethodDescsPiPP8PtrArray (libcoreclr.so + 0x7c914)
                                                #15 0x0000735e5467cda2 _ZN8Assembly17ExecuteMainMethodEPP8PtrArrayi (libcoreclr.so + 0x7cda2)
                                                #16 0x0000735e546aaedc _ZN8CorHost215ExecuteAssemblyEjPKDsiPS1_Pj (libcoreclr.so + 0xaaedc)
                                                #17 0x0000735e54668872 coreclr_execute_assembly (libcoreclr.so + 0x68872)
                                                #18 0x0000735e58092ed4 _Z19run_app_for_contextRK20hostpolicy_context_tiPPKc (libhostpolicy.so + 0x20ed4)
                                                #19 0x0000735e58093210 _Z7run_appiPPKc (libhostpolicy.so + 0x21210)
                                                #20 0x0000735e58094246 corehost_main (libhostpolicy.so + 0x22246)
                                                #21 0x0000735e580cfa52 _ZN10fx_muxer_t24handle_exec_host_commandERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK19host_startup_info_tS7_RKSt13unordered_mapI13known_optionsSt6vectorIS5_SaIS5_EE18known_options_hashSt8equal_toISC_ESaISt4pairIKSC_SF_EEEiPPKci11hos>
                                                #22 0x0000735e580ceafa _ZN10fx_muxer_t7executeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiPPKcRK19host_startup_info_tPciPi (libhostfxr.so + 0xeafa)
                                                #23 0x0000735e580cad67 hostfxr_main_startupinfo (libhostfxr.so + 0xad67)
                                                #24 0x00005db45173cb4b n/a (/nix/store/dyg5rxxfibxzjpm6i6ig3sca8idqv7xj-OpenTabletDriver-0.6.7/lib/OpenTabletDriver/OpenTabletDriver.UX.Gtk + 0x10b4b)
                                                #25 0x00005db45173ce6f n/a (/nix/store/dyg5rxxfibxzjpm6i6ig3sca8idqv7xj-OpenTabletDriver-0.6.7/lib/OpenTabletDriver/OpenTabletDriver.UX.Gtk + 0x10e6f)
                                                #26 0x0000735e5762b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                #27 0x0000735e5762b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                #28 0x00005db451733159 n/a (/nix/store/dyg5rxxfibxzjpm6i6ig3sca8idqv7xj-OpenTabletDriver-0.6.7/lib/OpenTabletDriver/OpenTabletDriver.UX.Gtk + 0x7159)
```

### Additional context

I have a working NixOS module patch already here: https://github.com/NixOS/nixpkgs/pull/543033. This isn't a full complete solution, but somewhat a workaround which lets us more closely match the upstream systemd service.

https://github.com/OpenTabletDriver/OpenTabletDriver/blob/af8736e0be57d4ddbbfbab08b05c6b727999079b/eng/bash/Generic/usr/lib/systemd/user/opentabletdriver.service#L1

### System metadata

```fish
crystal@seafoam ~/p/nixpkgs (master)> nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/crystal/.config/nix/nix.conf:/nix/store/d05m02ncjmq4061q7p7lvph41p2kgfx9-plasma-workspace-6.7.1/etc/xdg/nix/nix.conf:/nix/store/ksfk0a5jy792w2f26fbljm48sxpjaf0j-kglobalacceld-6.7.1/etc/xdg/nix/nix.conf:/nix/store/vsqy6zqfbsa90604x4a6qf3cf20fi8kn-baloo-6.27.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/crystal/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/crystal/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/crystal/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/crystal/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vjdi2nfyh74xnych9c6hk51il4jch2c6-lix-2.95.2/share`
 - nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`
```

### Notify maintainers


@gepbird 
@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543101
