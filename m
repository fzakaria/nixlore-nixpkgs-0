From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 27 Aug 2026 09:53:30 +0000
Message-ID: <548099.c5437334996@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5437334996
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it against the newest changes few things i notied:

Vulkan driver error

```
Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
```

On the open NVIDIA drivers, this fires when enabling Background Blur in camera settings. Confirmed cause: the app cannot find the ICD file (`nvidia_icd.json`). Setting it manually fixes it:

```
VK_ICD_FILENAMES=/nix/store/xyz-graphics-drivers/share/vulkan/icd.d/nvidia_icd.json \
  nix run github:nixos/nixpkgs/pull/548099/merge#sable-desktop
```

No Vulkan errors with that set, blur enabled and all. Maybe wrap the binary with `makeWrapper`/`wrapProgram` and set `VK_ICD_FILENAMES`. Note: This is not an error on my end, tested it with the cube and that worked fine

Can't unmute myself after muting, this reproduces most of the time but not always, happened again on a clean run, then didn't on the next one with no other change, could be upstream idk
