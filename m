From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 02 May 2026 21:15:25 +0000
Message-ID: <498612.c4364736752@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4364736752
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says after c7dfcad894b8b44ae78950b7bb6a7867267d4a05 `linuxPackages.nvidia-x11: separate proprietary kernel modules` `linuxPackages.nvidia_x11_legacy340.lib32.mod` now fails to eval on `master` as:

```
$ nix-instantiate -A linuxPackages.nvidia_x11_legacy340.lib32.mod
error:
       … while calling the 'abort' builtin
         at lib/customisation.nix:339:7:
          338|     else
          339|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          340|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "kernel" at pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix:5, did you mean "fennel"?'
```

The main problem here is a missing parameter.

Ideally `mod` should either be not defined, or `throw` a catchable failure.
