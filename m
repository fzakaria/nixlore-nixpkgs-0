From: "TheAyes" <TheAyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-gtk: Crash on Startup
Date: Fri, 22 May 2026 17:25:49 +0000
Message-ID: <523091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523091
X-GitHub-Login: TheAyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

KDE reports a service crash every single start after a few (3-5) seconds. The Crashed Process Viewer shows this:

Expand to view
```
           PID: 3786 (.xdg-desktop-po)
           UID: 1000 (ayes)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Fri 2026-05-22 19:15:43 CEST (27s ago)
  Command Line: /nix/store/a1ziyryw0lzsgxfyxh4m1giadvg4y7gy-xdg-desktop-portal-gtk-1.15.3/libexec/xdg-desktop-portal-gtk
    Executable: /nix/store/a1ziyryw0lzsgxfyxh4m1giadvg4y7gy-xdg-desktop-portal-gtk-1.15.3/libexec/.xdg-desktop-portal-gtk-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal-gtk.service
          Unit: user@1000.service
     User Unit: xdg-desktop-portal-gtk.service
         Slice: user-1000.slice
     Owner UID: 1000 (ayes)
       Boot ID: 6ee22e0ba0534131bf71b706d51e99af
    Machine ID: f31029ddd91344ab978d592f56f38894
      Hostname: io
       Storage: /var/lib/systemd/coredump/core.\x2exdg-desktop-po.1000.6ee22e0ba0534131bf71b706d51e99af.3786.1779470143000000.zst (present)
  Size on Disk: 1.1M
       Message: Process 3786 (.xdg-desktop-po) of user 1000 dumped core.
                
                Module /nix/store/a1ziyryw0lzsgxfyxh4m1giadvg4y7gy-xdg-desktop-portal-gtk-1.15.3/libexec/.xdg-desktop-portal-gtk-wrapped without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdconfsettings.so without build-id.
                Module libdatrie.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libthai.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libxkbregistry.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Stack trace of thread 3786:
                #0  0x00007191dc00b1b0 n/a (n/a + 0x0)
                #1  0x00007191df93d416 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18416)
                #2  0x00007191df954c71 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fc71)
                #3  0x00007191df95a784 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35784)
                #4  0x00007191df95a84f g_signal_emit (libgobject-2.0.so.0 + 0x3584f)
                #5  0x00007191df765bf3 g_file_monitor_source_dispatch (libgio-2.0.so.0 + 0x165bf3)
                #6  0x00007191df9ebbab g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62bab)
                #7  0x00007191df9ef188 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66188)
                #8  0x00007191df9efc87 g_main_loop_run (libglib-2.0.so.0 + 0x66c87)
                #9  0x00005b72d4af537e main (/nix/store/a1ziyryw0lzsgxfyxh4m1giadvg4y7gy-xdg-desktop-portal-gtk-1.15.3/libexec/.xdg-desktop-portal-gtk-wrapped + 0x1737e)
                #10 0x00007191de82b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #11 0x00007191de82b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #12 0x00005b72d4af54a5 _start (/nix/store/a1ziyryw0lzsgxfyxh4m1giadvg4y7gy-xdg-desktop-portal-gtk-1.15.3/libexec/.xdg-desktop-portal-gtk-wrapped + 0x174a5)
                
                Stack trace of thread 3813:
                #0  0x00007191de92320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007191dfa22e37 g_cond_wait (libglib-2.0.so.0 + 0x99e37)
                #2  0x00007191df9b30ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007191df9b35a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x00007191dea619c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #6  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 3814:
                #0  0x00007191de92320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007191dfa22e37 g_cond_wait (libglib-2.0.so.0 + 0x99e37)
                #2  0x00007191df9b30ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007191dfa238c4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9a8c4)
                #4  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #5  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 3817:
                #0  0x00007191de8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007191de89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007191de89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007191de917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007191df9ef278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007191df9efc87 g_main_loop_run (libglib-2.0.so.0 + 0x66c87)
                #6  0x00007191df742f0e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x142f0e)
                #7  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #8  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 3815:
                #0  0x00007191de8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007191de89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007191de89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007191de917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007191df9ef278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007191df9efa2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007191df9efa81 glib_worker_main (libglib-2.0.so.0 + 0x66a81)
                #7  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #8  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 3818:
                #0  0x00007191de8a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007191de89a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007191de89a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007191de917d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007191df9ef278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007191df9efa2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007191dc1f786d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #8  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 3816:
                #0  0x00007191de92320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007191dfa2335b g_cond_wait_until (libglib-2.0.so.0 + 0x9a35b)
                #2  0x00007191df9b306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007191df9b3739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007191dfa23c7f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9ac7f)
                #5  0x00007191dfa2360e g_thread_proxy (libglib-2.0.so.0 + 0x9a60e)
                #6  0x00007191de89dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007191de92563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
### Steps to reproduce

Start the System

### Expected behaviour

The Service shouldn't crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I'm Dual-Booting Windows.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.7-zen2, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523091
