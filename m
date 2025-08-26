From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76-io: install thelio-io ko file
Date: Tue, 26 Aug 2025 12:28:30 +0000
Message-ID: <436521.c3223974262@nixpkgs.nixlore.dev>
In-Reply-To: <436521@nixpkgs.nixlore.dev>
References: <436521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436521#issuecomment-3223974262
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine it should work, but seem to be having unrelated issues getting the 6.12 kernel to build in unstable:
> 
> ```
> warning: Git tree '/home/brian/tree/personal/nix-deploys' is dirty
> building the system configuration...
> warning: Git tree '/home/brian/tree/personal/nix-deploys' is dirty
> error: builder for '/nix/store/r5vmkzs1046k3m30f8x1p884x1gzgx89-linux-6.12.43-modules-shrunk.drv' failed with exit code 1;
>        last 3 log lines:
>        > kernel version is 6.12.43
>        > root module: xhci_pci
>        > modprobe: FATAL: Module xhci_pci not found in directory /nix/store/7b45s4s43kmbhh4kmi6gabkhywm87k54-linux-6.12.43-modules/lib/modules/6.12.43
>        For full logs, run:
>          nix log /nix/store/r5vmkzs1046k3m30f8x1p884x1gzgx89-linux-6.12.43-modules-shrunk.drv
> error: 1 dependencies of derivation '/nix/store/4fawyp9sgd0c5m72hsj777psy7rk0d1c-initrd-linux-6.12.43.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/gy7xp2h3ighx1zahy25x21dfi8hja77f-nixos-system-miacis-25.05.20250724.3ff0e34.drv' failed to build
> ```
> 
> Possibly this is because I am trying to build an unstable kernel on a stable system; my understand is "it should work"(tm).

Tangentally related; I have the same issue. I havn't been able to figure out *why* but it seems to be every kernel on unstable right now can't be used due to the missing `xhci_pci` module. I've been trying to find a solution for a couple of days.
