From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] linuxPackages.nvidiaPackages.legacy_*: update kernel patches
Date: Sun, 25 Oct 2026 10:06:24 +0000
Message-ID: <578687.rc4370447131@nixpkgs.nixlore.dev>
In-Reply-To: <578687.rc4370433907@nixpkgs.nixlore.dev>
References: <578687@nixpkgs.nixlore.dev> <578687.rc4370433907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578687#discussion_r4370447131
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -23,39 +24,6 @@ let
> [...]
> -    stripLen = 1;
> -    extraPrefix = "kernel/";
> -  };
> -
> -  kernel_6_19_patch = fetchpatch {
> -    url = "https://github.com/CachyOS/CachyOS-PKGBUILDS/raw/d5629d64ac1f9e298c503e407225b528760ffd37/nvidia/nvidia-utils/kernel-6.19.patch";
> -    hash = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
> -  };

This also appears to be the issue getting flagged by the formatter:
```console
[sema-undefined-variable] Error: undefined variable `kernel_6_19_patch`
    ╭─[pkgs/os-specific/linux/nvidia-x11/default.nix:57:21]
    │
 57 │     patchesOpen = [ kernel_6_19_patch ];
    ·                     ────────┬────────  
    ·                             ╰────────── undefined variable `kernel_6_19_patch`
────╯
```
