From: "Ink-Sakura" <Ink-Sakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes after connecting denoising albedo to the oidn node with the accurate prefilter
Date: Fri, 10 Apr 2026 03:26:38 +0000
Message-ID: <508283.c4219978241@nixpkgs.nixlore.dev>
In-Reply-To: <508283@nixpkgs.nixlore.dev>
References: <508283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508283#issuecomment-4219978241
X-GitHub-Login: Ink-Sakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I'm not so sure. I just created a new file and set these things (enabled CUDA and the vulkan backend in Preferences):

https://github.com/user-attachments/assets/137c75bb-689a-4352-8b0d-753217431954

The coredump seems the same:

                #0  0x00007fc4726293b5 abort (libc.so.6 + 0x293b5)
                #1  0x00007fc47262a3c8 __libc_message_impl.cold (libc.so.6 + 0x2a3c8)
                #2  0x00007fc4726aaa15 malloc_printerr (libc.so.6 + 0xaaa15)
                #3  0x00007fc4726acb5c _int_free_merge_chunk (libc.so.6 + 0xacb5c)
                #4  0x00007fc4726acd81 _int_free_chunk (libc.so.6 + 0xacd81)
                #5  0x00007fc3edf757d6 hwloc_linux__get_allowed_resources (libhwloc.so.15 + 0x3f7d6)
                #6  0x00007fc3edf80f4d hwloc_look_linuxfs (libhwloc.so.15 + 0x4af4d)
                #7  0x00007fc3edf415fe hwloc_discover_by_phase.isra.0 (libhwloc.so.15 + 0xb5fe)
                #8  0x00007fc3edf48f43 hwloc_topology_load (libhwloc.so.15 + 0x12f43)
                #9  0x00007fc3ee16bd19 __TBB_internal_initialize_system_topology (libtbbbind_2_5.so.3 + 0x2d19)
                #10 0x00007fc484b38f4b _ZN3tbb6detail2r115system_topology19initialization_implEv (libtbb.so.12 + 0x15f4b)
                #11 0x00007fc484b3903e _ZN3tbb6detail2d014atomic_do_onceIFvvEEEvRKT_RSt6atomicINS1_13do_once_stateEE.constprop.0 (libtbb.so.12 + 0x1603e)
                #12 0x00007fc484b3968d _ZN3tbb6detail2r115core_type_countEl (libtbb.so.12 + 0x1668d)
                #13 0x00007fc3edfaa37f _ZN4oidn9CPUEngineC2EPNS_9CPUDeviceEi (libOpenImageDenoise_device_cpu.so.2.4.1 + 0xe37f)
                #14 0x00007fc3edfa6e91 _ZN4oidn9CPUDevice4initEv (libOpenImageDenoise_device_cpu.so.2.4.1 + 0xae91)
                #15 0x00007fc46c02b01c _ZN4oidn6Device6commitEv (libOpenImageDenoise_core.so.2.4.1 + 0x2b01c)
                #16 0x00007fc483759769 oidnCommitDevice (libOpenImageDenoise.so.2 + 0x11769)

You actually dug up that doc btw... Cool!
