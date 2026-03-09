From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No driver found for AMD GPU after recent drop of amdvlk
Date: Mon, 09 Mar 2026 08:39:04 +0000
Message-ID: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`amdvlk` was recently dropped in #444693 

After updating my nixos-unstable input and rebooting, it seems my machine (AMD Radeon RX 9700 XT) is left without drivers.

I thought using
```nix
hardware.graphics = {
  enable = true;
  enable32Bit = true;
};
```
would suffice to install the drivers, but in my case it seems to not do that.

Unfortunately, rolling back to a previous generation doesn't fix this either, so I am currently left without graphics.

Running `vulkaninfo` returns:
```
ERROR: [Loader Message] Code 0: vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/soruce/vulkaninfo/./vulkaninfo.h:573:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498169
