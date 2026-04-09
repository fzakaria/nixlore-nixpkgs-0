From: "Ink-Sakura" <Ink-Sakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: crashes after connecting denoising albedo to the oidn node with the accurate prefilter
Date: Thu, 09 Apr 2026 10:51:32 +0000
Message-ID: <508283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508283
X-GitHub-Login: Ink-Sakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On my computer this issue has been around for the past few versions of Blender on NixOS, but it works fine on Windows. Both GPU and CPU compositing are broken. I don't know much about programming so i can only search around blindly for the cause. In the coredump, I found several lines that seem useful:

      #0  0x00007f71f40293b5 abort (libc.so.6 + 0x293b5)
      #1  0x00007f71f402a3c8 __libc_message_impl.cold (libc.so.6 + 0x2a3c8)
      #2  0x00007f71f40aaa15 malloc_printerr (libc.so.6 + 0xaaa15)
      #3  0x00007f71f40acb48 _int_free_merge_chunk (libc.so.6 + 0xacb48)
      #4  0x00007f71f40acd81 _int_free_chunk (libc.so.6 + 0xacd81)
      #5  0x00007f71694587d6 hwloc_linux__get_allowed_resources (libhwloc.so.15 + 0x3f7d6)
      #6  0x00007f7169463f4d hwloc_look_linuxfs (libhwloc.so.15 + 0x4af4d)
      #7  0x00007f71694245fe hwloc_discover_by_phase.isra.0 (libhwloc.so.15 + 0xb5fe)
      #8  0x00007f716942bf43 hwloc_topology_load (libhwloc.so.15 + 0x12f43)
      #9  0x00007f719125ed19 __TBB_internal_initialize_system_topology (libtbbbind_2_5.so.3 + 0x2d19)
      #10 0x00007f72064b9f4b _ZN3tbb6detail2r115system_topology19initialization_implEv (libtbb.so.12 + 0x15f4b)
      #11 0x00007f72064ba03e _ZN3tbb6detail2d014atomic_do_onceIFvvEEEvRKT_RSt6atomicINS1_13do_once_stateEE.constprop.0 (libtbb.so.12 + 0x1603e)
      #12 0x00007f72064ba68d _ZN3tbb6detail2r115core_type_countEl (libtbb.so.12 + 0x1668d)
      #13 0x00007f713c07537f _ZN4oidn9CPUEngineC2EPNS_9CPUDeviceEi (libOpenImageDenoise_device_cpu.so.2.4.1 + 0xe37f)
      #14 0x00007f713c071e91 _ZN4oidn9CPUDevice4initEv (libOpenImageDenoise_device_cpu.so.2.4.1 + 0xae91)
      #15 0x00007f71eda2b01c _ZN4oidn6Device6commitEv (libOpenImageDenoise_core.so.2.4.1 + 0x2b01c)
      #16 0x00007f7205217769 oidnCommitDevice (libOpenImageDenoise.so.2 + 0x11769)

AI told me that these might be related to TBB using the RTLD_DEEPBIND flag, causing a mismatch in memory allocation and deallocation inside the hwloc library. Then I was told to start Blender with TBB_ENABLE_SANITIZERS=1, and indeed it was able to render. But it seems dirty after all, or all of the above are irrelevant... Is there a better solution?


## Notify maintainers

@amarshall
@veprbl

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508283
