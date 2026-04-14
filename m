From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Tue, 14 Apr 2026 21:52:06 +0000
Message-ID: <510065.rc3082712193@nixpkgs.nixlore.dev>
In-Reply-To: <510065.patch.0fcb031c250f@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev> <510065.patch.0fcb031c250f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#discussion_r3082712193
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -239,6 +239,10 @@ rec {
>      config = "m68k-unknown-linux-gnu";
>    };
>  
> +  sh4 = {
> +    config = "sh4-unknown-linux-gnu";

iirc, you can technically run the kernel and if we throw something in here then we can get a Linux kernel built:
```
       error: attribute 'target' missing
       at /nix/store/vz9vqwjphwaigr7cwz5r9gzj6k9c3bzf-source/pkgs/os-specific/linux/kernel/build.nix:233:7:
          232|       "KBUILD_BUILD_VERSION=1-NixOS"
          233|       stdenv.hostPlatform.linux-kernel.target
             |       ^
          234|       "vmlinux" # for "perf" and things like that
```
