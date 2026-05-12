From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Tue, 12 May 2026 06:45:51 +0000
Message-ID: <498612.c4427993409@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4427993409
X-GitHub-Login: alextzulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Separated Proprietary Kernel Modules: The linuxPackages.nvidia-x11 kernel modules are now separated for better modularity.

So, does this mean that the kernel modules are no longer installed from the .run file?

Sorry if it's a dumb question, I read the commit but I'm new to the nix language and I didn't understand anything.

The latest 580 driver from nvidia is 580.159.03 released a month ago. On NixOS master the latest `legacy_580` is 580.142.

If I need 580.159.03 because of a kernel update I have to do an override to get it to use the newer .run file:

`package = config.boot.kernelPackages.nvidiaPackages.legacy_580.overrideAttrs {`
        `version = "580.159.03";`
        `src = pkgs.fetchurl {`
          `url = "https://us.download.nvidia.com/XFree86/Linux-x86_64/580.159.03/NVIDIA-Linux-x86_64-580.159.03.run";`
          `sha256 = "1zcpbp859h5whym0r54a3xrkqdl7z3py1hg8n8hv0c89nqvfd6r1";`
        `};`
      `};`

But if the kernel modules are no longer installed from the .run file, then what do I do?
