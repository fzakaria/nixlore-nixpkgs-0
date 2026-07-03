From: "Erizur" <Erizur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 06:09:25 +0000
Message-ID: <538006.c4873073158@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4873073158
X-GitHub-Login: Erizur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did an unstable upgrade from late May to yesterday's commits, and ~I can reproduce this problem~ as well:
```
-> % vulkaninfo | head                                                                                                  
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -9 from call to vkCreateInstance in ICD /nix/store/gqpsfqzgbcbwbh12n3sjxk2x4gqgy8lq-mesa-26.1.3/lib/libvulkan_dzn.so. Skipping this driver.
WARNING: radv is not a conformant Vulkan implementation, testing use only.
WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPlanePropertiesKHR!
WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPropertiesKHR!
==========
VULKANINFO
==========

Vulkan Instance Version: 1.4.341


Instance Extensions: count = 26
===============================
	VK_EXT_acquire_drm_display             : extension revision 1
```

```
-> % strace -e openat,ioctl eglinfo 2>&1 | grep dri | grep swrast                                                                      mesa-demos
EGL driver name: swrast
```

```
-> % nix-store --query --requisites $(which glxinfo) | grep mesa                                                          
/nix/store/wq42x6sf3mqxbx641bwh8msmhh5g8bsn-mesa-libgbm-26.0.3
/nix/store/4za21zmndkcwj0x2dznadb34fbp1skhw-mesa-demos-9.0.0

-> % nix-store --query --requisites $(which eglinfo) | grep mes                                                           
/nix/store/wq42x6sf3mqxbx641bwh8msmhh5g8bsn-mesa-libgbm-26.0.3
/nix/store/4za21zmndkcwj0x2dznadb34fbp1skhw-mesa-demos-9.0.0
```

Reverting to my old unstable pin for now.
**UPDATE**: I had a totally different problem on my end so my report here isn't useful nor comes to this case. Please ignore.
