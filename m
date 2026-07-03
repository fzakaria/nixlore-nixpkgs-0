From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 02:17:32 +0000
Message-ID: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Possibly related to #528962 . In certain applications (tested ghostty and lem so far) OpenGL and/or EGL fails to create a context. That is when I discovered #528962 and went through similar diagnostics to see the following:


```
> strace -e openat,ioctl eglinfo 2>&1 | grep dri | grep swrast
EGL driver name: swrast
```

```
❯ eglinfo | head -40
_amdgpu_device_initialize: amdgpu_query_info(ACCEL_WORKING) failed (-13)
EGL client extensions string:
    EGL_EXT_client_extensions, EGL_EXT_device_base, 
    EGL_EXT_device_enumeration, EGL_EXT_device_query, EGL_EXT_explicit_device, 
    EGL_EXT_platform_base, EGL_EXT_platform_device, EGL_EXT_platform_wayland, 
...
```

and possibly the most damning

```
❯ vulkaninfo | head
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -9 from call to vkCreateInstance in ICD /nix/store/gqpsfqzgbcbwbh12n3sjxk2x4gqgy8lq-mesa-26.1.3/lib/libvulkan_dzn.so. Skipping this driver.
WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPlanePropertiesKHR!
WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPropertiesKHR!
==========
VULKANINFO
==========
```

Note that games seem to be running just fine and using the dGPU. 

I tried the solution outlined in #528962 but it didn't work. 

### Steps to reproduce

Be on Mesa driver 26.1.3.
Try launching ghostty or lem


### Expected behaviour

Ghostty, Lem and other OpenGL/EGL apps that rely on hardware accel work

### Screenshots

_No response_

### Relevant log output

```console
07q5c8l8zn8rs33a9sidpyiqcg8yj5n3-mesa-demos-9.0.0_fish-completions.drv
0y9nfb9cipa3l67xnhq1k69hx50cr1js-mesa-gl-headers-25.1.0.drv
0zkkjk3j9agihsngfbadhmqsk1qiq92q-mesa-libgbm-26.0.3.drv
14xim3c43hx1aq5ffw1r6ak079x3qxs6-mesa-gl-headers-25.1.0.drv
2lq8ihiy3d2b2xa0m9mnwdqhscczzb2m-mesa-24.2.8
39vdnrr19wdp843c542j1qppr946nyx6-mesa-rust-package-cache.drv
4lz7q8drnxq1n9ji8pqx9m855g29r34v-mesa-libgbm-25.1.0
4za21zmndkcwj0x2dznadb34fbp1skhw-mesa-demos-9.0.0
5m8gv2bqi6smlqx30gin0vw4pdv4das5-mesa-libgbm-25.1.0
5p8anqgj45hyyz4y2fjrsf19kzkn4j0n-mesa-24.2.8.drv
5qai2i11vl31xf32snb97aainkvygdrl-mesa-26.1.3.drv
5x1q1c9xvamwgl404mxl11qr5iyigx33-mesa-rust-package-cache.drv
6qypr1709m3gi4f9s6dxli26f0wz41jy-mesa-libgbm-26.0.3.drv
6scmj2a486rl26van6l5wp251z6r2gjh-mesa-gl-headers-25.1.0.drv
9b2ycl7hdxpa09zy8z26xwfy61hs84mf-mesa-demos-9.0.0.tar.xz.drv
9g1k7zk2h6013f1a7mdvi72f261pihym-mesa-libgbm-25.1.0
b3kfwxmfk7bv614584fmn7q0f76ri4n6-mesa-libgbm-26.0.3
blll3w6a8qx2mzdid9jvqfz3y2s1b3gr-mesa-26.1.3.drv
dagj200k7q4rc0nw25dcws5lg5si7pg8-mesa-rust-package-cache.drv
fh6mhsdlrfd5850dranvl7398zxc6big-mesa-libgbm-25.1.0.drv
gf913v3xp1k5dpxblgbcirhjwd1j9nk8-mesa-gl-headers-25.1.0.drv
gqpsfqzgbcbwbh12n3sjxk2x4gqgy8lq-mesa-26.1.3
jd6ifcmqwcrzln0hi5myhb6xwlifdf1b-mesa-25.2.4
kih7zdj5dhv7vfbzaj16rs4pd5prz9bl-mesa-gl-headers-25.1.0.drv
m886i6fv2xz1zi0pnn777hbrm0ck360v-mesa-libgbm-25.1.0.drv
mhmnjhxm27x9dm6xmsnxzdkayqyvsjy7-mesa-gl-headers-25.1.0.drv
pdh8kz3yaqpml1pk0msqfgkxqkis3yjb-mesa-libgbm-25.1.0.drv
pdqwrmzwxkfivj785qy60mjkbzmzpmrl-mesa-libgbm-25.1.0.drv
ph9fdx8cni13app0kh5vrak30an4ajgs-mesa-gl-headers-25.1.0.drv
pw8v6hlrg7lz2d3x115x3zy80bbhx1x9-mesa-libgbm-25.1.0
q68h6za0xfmq9yf4pl65l9skkv779qi0-mesa-gl-headers-25.1.0.drv
qn8vnp6zc54l4230a0rbhs6dzshdzyrc-mesa-gl-headers-25.1.0.drv
w9nfr4mimjx3bq3wn1gdgz4zp8605c0h-mesa-25.2.4.drv
wq42x6sf3mqxbx641bwh8msmhh5g8bsn-mesa-libgbm-26.0.3
xkbxfxr5kqjmaqcl443d4kamglr5bv4h-mesa-26.1.3
yhry0gy04f8z2k092k3y23mbrnqm53dl-mesa-demos-9.0.0.drv
```

### Additional context

Seems like there's quite a few versions of mesa in the store when there shouldn't be (I deleted all the old revisions of the system). (posting in logs)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers


@K900 @vcunat 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538006
