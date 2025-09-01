From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 17:40:46 +0000
Message-ID: <439229.rc2314402580@nixpkgs.nixlore.dev>
In-Reply-To: <439229.patch.8b2610a9ee7d@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.patch.8b2610a9ee7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314402580
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -714,6 +712,7 @@ in
>          xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
>          amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
>          kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
> +        perf = lib.warnOnInstantiate "linuxPackages.perf is now perf"; # Added 2025-08-28

```suggestion
        perf = lib.warnOnInstantiate "linuxPackages.perf is now perf" pkgs.perf; # Added 2025-08-28
```
