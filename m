From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Fri, 05 Sep 2025 17:41:26 +0000
Message-ID: <429624.c3259247750@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3259247750
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is making me unable to use Linux 6.16 and 6.15 has reached end of life and cannot be used either, and I believe a lot of people having liked this issue are also in the same boat

To me, it seems we have 5 options:
- Not to rebuild anything until 25.11 is released
- Go back to Linux LTS
- Rebase NixOS to master
- Use nvidia (not nvidia-open)
- Pin the latest working nvidia-open module

Logs, just in case
```console
[malix@nixos:~]$ (cd /etc/nixos/ && sudo ./rebuild.sh)
[sudo] password for malix:
warning: updating lock file "/etc/nixos/flake.lock":
• Updated input 'determinate':
    'https://api.flakehub.com/f/pinned/DeterminateSystems/determinate/3.11.0/01991164-458d-7012-9bd0-b2aaba3049d1/source.tar.gz?narHash=sha256-9IcRHtHNGZAJ6TzAkz3G4gJf3Vh6ruWYekmV3vWiFZg%3D' (2025-09-03)
  → 'https://api.flakehub.com/f/pinned/DeterminateSystems/determinate/3.11.1/01991762-b4e5-7a3b-8bfc-5d0f1ed4965e/source.tar.gz?narHash=sha256-BLUHtWWoHFR6UJJJwkmivSv7RTjo92wlT0Y7kbCd2MY%3D' (2025-09-05)
• Updated input 'determinate/determinate-nixd-aarch64-darwin':
    'https://install.determinate.systems/determinate-nixd/tag/v3.11.0/macOS?narHash=sha256-2hh/7cbdn7SBVWpOV1gYfkrtlDTodCH6UUpu0SHY2wI%3D'
  → 'https://install.determinate.systems/determinate-nixd/tag/v3.11.1/macOS?narHash=sha256-Dym4kTLMTxAxNyZcrHRKRVMBINQPA7qgr%2B7dHozNrps%3D'
• Updated input 'determinate/determinate-nixd-aarch64-linux':
    'https://install.determinate.systems/determinate-nixd/tag/v3.11.0/aarch64-linux?narHash=sha256-LwKQ/fo5K2t16z6PgD/gFc0UaFNgJEdKaG7Kon63aJE%3D'
  → 'https://install.determinate.systems/determinate-nixd/tag/v3.11.1/aarch64-linux?narHash=sha256-eYVSpk%2Bly2YRSYvgT47ABmFRwG0DliNO/8ntBkoRmjI%3D'
• Updated input 'determinate/determinate-nixd-x86_64-linux':
    'https://install.determinate.systems/determinate-nixd/tag/v3.11.0/x86_64-linux?narHash=sha256-kiwI4TbmtkgLH4BOM%2Bg7mIqRhPJc635JzZgGi6isjxU%3D'
  → 'https://install.determinate.systems/determinate-nixd/tag/v3.11.1/x86_64-linux?narHash=sha256-ZvRoKG/v0WS2XrDgkV%2B/hq3ARGokGisyelncKwlefvk%3D'
• Updated input 'determinate/nix':
    'https://api.flakehub.com/f/pinned/DeterminateSystems/nix-src/3.11.0/0199115d-cc20-7faa-8329-b54571934f81/source.tar.gz?narHash=sha256-j9705/Sz7wuqrZv/KxazsltKev%2BJFC7uxeo7fyS4jW0%3D' (2025-09-03)
  → 'https://api.flakehub.com/f/pinned/DeterminateSystems/nix-src/3.11.1/01991737-661d-7932-b7c9-d3a0499b4c3f/source.tar.gz?narHash=sha256-/XtKs/hpYXJPeT3WppFVFZH1WvPDmeTt11hMWt/Bwas%3D' (2025-09-04)
• Updated input 'nixos-hardware':
    'github:NixOS/nixos-hardware/ba6fab29768007e9f2657014a6e134637100c57d?narHash=sha256-kUb5hehaikfUvoJDEc7ngiieX88TwWX/bBRX9Ar6Tac%3D' (2025-09-03)
  → 'github:NixOS/nixos-hardware/7e56e39db4008521552e9d2b0d9ae9bf8e0cdce2?narHash=sha256-wAgZ%2BBaRR/cqmKP0bWnJ9rO9KLz91R5aOdJiT%2Bk/J2E%3D' (2025-09-05)
• Updated input 'nixpkgs-stable':
    'github:NixOS/nixpkgs/0e6684e6c5755325f801bda1751a8a4038145d7d?narHash=sha256-6tooT142NLcFjt24Gi4B0G1pgWLvfw7y93sYEfSHlLI%3D' (2025-09-03)
  → 'github:NixOS/nixpkgs/fe83bbdde2ccdc2cb9573aa846abe8363f79a97a?narHash=sha256-PLoSjHRa2bUbi1x9HoXgTx2AiuzNXs54c8omhadyvp0%3D' (2025-09-04)
building the system configuration...
error:
       … while calling the 'head' builtin
         at «github:NixOS/nixpkgs/fe83bbdde2ccdc2cb9573aa846abe8363f79a97a?narHash=sha256-PLoSjHRa2bUbi1x9HoXgTx2AiuzNXs54c8omhadyvp0%3D»/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/fe83bbdde2ccdc2cb9573aa846abe8363f79a97a?narHash=sha256-PLoSjHRa2bUbi1x9HoXgTx2AiuzNXs54c8omhadyvp0%3D»/lib/modules.nix:1083:7:
         1082|     // {
         1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1084|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/4pabx3k30a5jqk29194rjv4x6hm7vcj8-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/4pabx3k30a5jqk29194rjv4x6hm7vcj8-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services':

       … while evaluating definitions from `/nix/store/4pabx3k30a5jqk29194rjv4x6hm7vcj8-source/nixos/modules/services/logging/logrotate.nix':

       … while evaluating the option `services.logrotate.enable':

       … while evaluating the option `users.groups':

       … while evaluating definitions from `/nix/store/4pabx3k30a5jqk29194rjv4x6hm7vcj8-source/nixos/modules/config/resolvconf.nix':

       … while evaluating the option `networking.resolvconf.enable':

       … while evaluating the option `environment.etc':

       … while evaluating definitions from `/nix/store/4pabx3k30a5jqk29194rjv4x6hm7vcj8-source/nixos/modules/hardware/video/nvidia.nix':

       … while evaluating the option `hardware.nvidia.enabled':

       … while evaluating the option `hardware.nvidia.package':

       … while evaluating the option `boot.kernelPackages':

       … while evaluating definitions from `/nix/store/p6av4ix5fz6m7rvspj4a3p5i89mh9vav-source/configuration.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: linux 6.15 was removed because it reached its end of life upstream
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."nixos".config.system.build.toplevel' --option extra-substituters https://install.determinate.systems --option extra-trusted-public-keys cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM= --no-link' returned non-zero exit status 1.

[malix@nixos:~]$ ^CDO_EDITOR="zeditor --wait" sudoedit /etc/nixos/flake.nix

[malix@nixos:~]$ SUDO_EDITOR="zeditor --wait" sudoedit /etc/nixos/configuration.nix
[sudo] password for malix:

[malix@nixos:~]$ (cd /etc/nixos/ && sudo ./rebuild.sh)
building the system configuration...
error: Cannot build '/nix/store/fwk664y19rmpjxrc76id0cj4qnwas58x-nvidia-open-6.16.4-570.153.02.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/57nsca4lnd10jkj1jczbzalbp32hzi4i-nvidia-open-6.16.4-570.153.02
       Last 25 log lines:
       > In file included from ././common/inc/nv-pci.h:28,
       >                  from nvidia/nv-pci.c:26:
       > nvidia/nv-pci.c: In function 'nv_pci_probe':
       > ././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
       >   571 |             NV_MEMDBG_ADD(ptr, size); \
       >       |                                     ^
       > nvidia/nv-pci.c:774:5: note: in expansion of macro 'NV_KZALLOC'
       >   774 |     NV_KZALLOC(nvl, sizeof(nv_linux_state_t));
       >       |     ^~~~~~~~~~
       > nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map':
       > nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic' [-Wimplicit-function-declaration]
       >   844 |         dma_buf_attachment_is_dynamic(attachment) &&
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >   CC [M]  nvidia/os-mlock.o
       >   CC [M]  nvidia/os-pci.o
       > make[5]: *** [/nix/store/lizbcwcjkzhcvi22n0sayfrjzhyha4w0-linux-6.16.4-dev/lib/modules/6.16.4/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/lizbcwcjkzhcvi22n0sayfrjzhyha4w0-linux-6.16.4-dev/lib/modules/6.16.4/source/Makefile:2003: .] Error 2
       > make[3]: *** [/nix/store/lizbcwcjkzhcvi22n0sayfrjzhyha4w0-linux-6.16.4-dev/lib/modules/6.16.4/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/lizbcwcjkzhcvi22n0sayfrjzhyha4w0-linux-6.16.4-dev/lib/modules/6.16.4/source'
       > make[1]: *** [Makefile:115: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
         nix log /nix/store/fwk664y19rmpjxrc76id0cj4qnwas58x-nvidia-open-6.16.4-570.153.02.drv
error: Cannot build '/nix/store/y7pbq023gy98cscswy35gwz5syl7w7s7-linux-6.16.4-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0b20jp4m884rl4fsazqfi5c5i9nv5p44-linux-6.16.4-modules
error: Cannot build '/nix/store/9c44m24g470bqp51n4z898xp4hvbfb8v-nixos-system-nixos-25.05.20250904.fe83bbd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/40n4hlc8321vbb0nx81s2rz7692frjs0-nixos-system-nixos-25.05.20250904.fe83bbd
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."nixos".config.system.build.toplevel' --option extra-substituters https://install.determinate.systems --option extra-trusted-public-keys cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM= --no-link' returned non-zero exit status 1.

[malix@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"

unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/0.1' into the Git cache...
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info
copying path '/nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.05 (Warbler), 25.05.20250903.0e6684e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.0) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ibws0zkigqq72l9269vx70isbcg5r0hp-source`

[malix@nixos:~]$ cat /etc/nixos/rebuild.sh
#!/bin/sh

cd /etc/nixos/

nix flake update

nixos-rebuild switch \
        --flake .#nixos \
        --option extra-substituters https://install.determinate.systems \
        --option extra-trusted-public-keys cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM= \
```
