From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open
Date: Tue, 02 Dec 2025 21:14:21 +0000
Message-ID: <467145.c3603995380@nixpkgs.nixlore.dev>
In-Reply-To: <467145@nixpkgs.nixlore.dev>
References: <467145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467145#issuecomment-3603995380
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me.
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable // {
  open = config.boot.kernelPackages.nvidiaPackages.stable.open.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "get_dev_pagemap.patch";
        url = "https://github.com/NVIDIA/open-gpu-kernel-modules/commit/3e230516034d29e84ca023fe95e284af5cd5a065.patch";
        hash = "sha256-BhL4mtuY5W+eLofwhHVnZnVf0msDj7XBxskZi8e6/k8=";
      })
    ];
  });
};
```
