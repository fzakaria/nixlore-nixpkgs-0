From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weston: sddm not starting with weston 15.0.1
Date: Mon, 22 Jun 2026 22:41:27 +0000
Message-ID: <534411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534411
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Starting SDDM on wayland causes weston to trigger a core dump. Visually my screens are black, except for a blinking cursor (or blinking underscore) in the top left corner



### Steps to reproduce

reboot into an affected version (I'm on a0374025a863d007d98e3297f6aa46cc3141c2f0), try logging in using SDDM on wayland.

### Expected behaviour

SDDM shows the usual login screen

### Screenshots

_No response_

### Relevant log output

```console
Jun 23 00:02:35 quetzalcoatl systemd-coredump[3842]: [🡕] Process 3739 (weston) of user 175 dumped core.

                                                     Module /nix/store/5bqblxcrbgcz619567krbxld7asc2cgf-weston-15.0.1/bin/weston without build-id.
                                                     Module kiosk-shell.so without build-id.
                                                     Module libxcb-shm.so.0 without build-id.
                                                     Module libX11.so.6 without build-id.
                                                     Module libGLdispatch.so.0 without build-id.
                                                     Module libGLESv2.so.2 without build-id.
                                                     Module libEGL.so.1 without build-id.
                                                     Module gl-renderer.so without build-id.
                                                     Module libpciaccess.so.0 without build-id.
                                                     Module libbz2.so.1 without build-id.
                                                     Module liblzma.so.5 without build-id.
                                                     Module libXdmcp.so.6 without build-id.
                                                     Module libXau.so.6 without build-id.
                                                     Module libxml2.so.16 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libX11-xcb.so.1 without build-id.
                                                     Module libdrm_intel.so.1 without build-id.
                                                     Module libdrm_amdgpu.so.1 without build-id.
                                                     Module libxcb-dri3.so.0 without build-id.
                                                     Module libxcb-xfixes.so.0 without build-id.
                                                     Module libxshmfence.so.1 without build-id.
                                                     Module libxcb-present.so.0 without build-id.
                                                     Module libxcb-sync.so.1 without build-id.
                                                     Module libxcb-randr.so.0 without build-id.
                                                     Module libxcb.so.1 without build-id.
                                                     Module libsensors.so.5 without build-id.
                                                     Module libzstd.so.1 without build-id.
                                                     Module libexpat.so.1 without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libseat.so.1 without build-id.
                                                     Module libgbm.so.1 without build-id.
                                                     Module drm-backend.so without build-id.
                                                     Module libpcre2-8.so.0 without build-id.
                                                     Module libcap-ng.so.0 without build-id.
                                                     Module libncursesw.so.6 without build-id.
                                                     Module libreadline.so.8 without build-id.
                                                     Module libgudev-1.0.so.0 without build-id.
                                                     Module libaudit.so.1 without build-id.
                                                     Module liblua.so.5.4 without build-id.
                                                     Module libwacom.so.9 without build-id.
                                                     Module libmtdev.so.1 without build-id.
                                                     Module libffi.so.8 without build-id.
                                                     Module libpam.so.0 without build-id.
                                                     Module libxkbcommon.so.0 without build-id.
                                                     Module libdrm.so.2 without build-id.
                                                     Module libdisplay-info.so.2 without build-id.
                                                     Module libevdev.so.2 without build-id.
                                                     Module libinput.so.10 without build-id.
                                                     Module libweston-15.so.0 without build-id.
                                                     Module libexec_weston.so.0 without build-id.
                                                     Stack trace of thread 3739:
                                                     #0  0x00007bbf042c8dcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                                     #1  0x00007bbf0426b65e raise (libc.so.6 + 0x4265e)
                                                     #2  0x00007bbf04252350 abort (libc.so.6 + 0x29350)
                                                     #3  0x00007bbf042522b9 __assert_fail_base.cold (libc.so.6 + 0x292b9)
                                                     #4  0x00007bbf0339671e atomic_flip_handler.cold (drm-backend.so + 0xd71e)
                                                     #5  0x00007bbf03ee5be0 drmHandleEvent (libdrm.so.2 + 0x10be0)
                                                     #6  0x00007bbf033a4301 on_drm_input (drm-backend.so + 0x1b301)
                                                     #7  0x00007bbf0417e312 wl_event_loop_dispatch (libwayland-server.so.0 + 0xd312)
                                                     #8  0x00007bbf0417b795 wl_display_run (libwayland-server.so.0 + 0xa795)
                                                     #9  0x00007bbf044484f6 wet_main (libexec_weston.so.0 + 0x144f6)
                                                     #10 0x00007bbf04254285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                     #11 0x00007bbf04254338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                     #12 0x000059ddcb86f085 _start (/nix/store/5bqblxcrbgcz619567krbxld7asc2cgf-weston-15.0.1/bin/weston + 0x1085)

                                                     Stack trace of thread 3743:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3745:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3748:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3747:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3746:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3749:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3751:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3762:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3742:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3744:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)

                                                     Stack trace of thread 3750:
                                                     #0  0x00007bbf042cf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                     #1  0x00007bbf042c300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                     #2  0x00007bbf042c378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                                                     #3  0x00007bbf042c61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                                                     #4  0x00007bbf00135809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                                                     #5  0x00007bbf000e851c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                                                     #6  0x00007bbf00135738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                                                     #7  0x00007bbf042c6d53 start_thread (libc.so.6 + 0x9dd53)
                                                     #8  0x00007bbf0434e63c __clone3 (libc.so.6 + 0x12563c)
                                                     ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

Can't boot into the problematic system, built from a0374025a863d007d98e3297f6aa46cc3141c2f0, so this output is from my previous generation. Not sure how useful that is.

# nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/zny1nwmq6v9bkmjgpqrgngy7n7653mfh-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.20260618.e8210c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zny1nwmq6v9bkmjgpqrgngy7n7653mfh-source`



### Notify maintainers

@alyssais 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/534411
