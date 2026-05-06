From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell: crash when activating Signal Desktop from app indicator
Date: Wed, 06 May 2026 13:13:57 +0000
Message-ID: <517307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517307
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

This seems to be some kind of strange interaction between `signal-desktop`, `gnome-shell` and `gnomeExtensions.appindicator`.

When Signal is closed to the app indicator tray, attempts to raise it sometimes cause `gnome-shell` to crash, taking my entire desktop session down with it. I cannot reproduce this consistently, and am unsure what causes it. It seems to happen specifically after my system has been operating for a while (multiple hours).

### Steps to reproduce

1. Launch Gnome
2. Launch Signal, and ensure it is configured to close to the system tray
3. ... unsure ... maybe wait?
4. Attempt to show Signal from the system tray

https://github.com/user-attachments/assets/8495a9da-99a1-4fb6-ae8d-976f4966865c

5. Gnome Shell crashes

### Expected behaviour

Signal Desktop activates as expected.

### Screenshots

_No response_

### Relevant log output

After the error occurs, I get the following output from `coredumpctl`
```
TIME                            PID   UID GID SIG     COREFILE  EXE                                                                                                                     SIZE
Wed 2026-05-06 22:48:00 AEST   2441  1000 100 SIGABRT present   /nix/store/f4xr4fx4avglddkv3n76n8hk9g6h5q4c-gnome-shell-49.4/bin/.gnome-shell-wrapped                                  58.3M
Wed 2026-05-06 22:48:04 AEST  15740  1000 100 SIGSEGV present   /opt/zoom/zoom                                                                                                         43.4M
Wed 2026-05-06 22:48:55 AEST   2605  1000 100 SIGTRAP truncated /nix/store/mb6xfng7phc16qr0cqfk5pdfj7f80qpc-electron-unwrapped-41.3.0/libexec/electron/electron                        18.9M
```
I believe that the Zoom segfault is unrelated, and is caused by Zoom being a mess, and segfaulting when it gets a `SIGHUP` or something.

Stack trace from `coredumpctl gdb [gnome-shell PID]`:

Click to view
```
#0  __pthread_kill_implementation (threadid=<optimized out>, signo=signo@entry=6, no_tid=no_tid@entry=0) at pthread_kill.c:44
#1  0x00007f4b82e9cb13 in __pthread_kill_internal (threadid=<optimized out>, signo=6) at pthread_kill.c:78
#2  0x00007f4b82e4190e in __GI_raise (sig=sig@entry=6) at ../sysdeps/posix/raise.c:26
#3  0x00005a66f7268106 in dump_gjs_stack_on_signal_handler (signo=6) at ../src/main.c:455
#4  <signal handler called>
#5  __pthread_kill_implementation (threadid=<optimized out>, signo=signo@entry=6, no_tid=no_tid@entry=0) at pthread_kill.c:44
#6  0x00007f4b82e9cb13 in __pthread_kill_internal (threadid=<optimized out>, signo=6) at pthread_kill.c:78
#7  0x00007f4b82e4190e in __GI_raise (sig=sig@entry=6) at ../sysdeps/posix/raise.c:26
#8  0x00007f4b82e28942 in __GI_abort () at abort.c:79
#9  0x00007f4b83c5e102 in g_assertion_message (domain=domain@entry=0x7f4b837b49ca "Clutter", file=file@entry=0x7f4b837bee60 "../clutter/clutter/clutter-paint-nodes.c", line=line@entry=932,
    func=func@entry=0x7f4b837d9950 <__func__.10> "clutter_actor_node_new", message=message@entry=0x5a6714daffe0 "assertion failed: (actor != NULL)") at ../glib/gtestutils.c:3459
#10 0x00007f4b83cd03b3 in g_assertion_message_expr (domain=0x7f4b837b49ca "Clutter", file=0x7f4b837bee60 "../clutter/clutter/clutter-paint-nodes.c", line=932, func=0x7f4b837d9950 <__func__.10> "clutter_actor_node_new", expr=<optimized out>)
    at ../glib/gtestutils.c:3485
#11 0x00007f4b8377fe5f in clutter_actor_node_new () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#12 0x00007f4b8375ceb5 in clutter_effect_real_paint () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#13 0x00007f4b8373214d in clutter_actor_continue_paint () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#14 0x00007f4b83781c7a in clutter_paint_node_paint () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#15 0x00007f4b83781c2b in clutter_paint_node_paint () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#16 0x00007f4b837395cf in clutter_actor_paint () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/mutter-17/libmutter-clutter-17.so.0
#17 0x00007f4b8331d308 in create_framebuffer_from_window_actor () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/libmutter-17.so.0
#18 0x00007f4b8331f0ae in meta_window_actor_paint_to_content () from /nix/store/zy6fc2qvmjn4zw5nfpjm70zygf7f52kc-mutter-49.4/lib/libmutter-17.so.0
#19 0x00007f4b82606052 in ffi_call_unix64 () from /nix/store/6rwsi7k52chjbpxr74khmzdr5hzlc4bb-libffi-3.5.2/lib/libffi.so.8
#20 0x00007f4b8260460d in ffi_call_int () from /nix/store/6rwsi7k52chjbpxr74khmzdr5hzlc4bb-libffi-3.5.2/lib/libffi.so.8
#21 0x00007f4b826055ae in ffi_call () from /nix/store/6rwsi7k52chjbpxr74khmzdr5hzlc4bb-libffi-3.5.2/lib/libffi.so.8
#22 0x00007f4b838d3b06 in Gjs::Function::invoke(JSContext*, JS::CallArgs const&, JS::Handle<JSObject*>, _GIArgument*) [clone .localalias] () from /nix/store/z31m80cmj9iz8nqapjg7g77df2zjnx6l-gjs-1.86.0/lib/libgjs.so.0
#23 0x00007f4b838d4797 in Gjs::Function::call(JSContext*, unsigned int, JS::Value*) () from /nix/store/z31m80cmj9iz8nqapjg7g77df2zjnx6l-gjs-1.86.0/lib/libgjs.so.0
#24 0x00007f4b8118093f in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#25 0x00007f4b81172522 in js::Interpret(JSContext*, js::RunState&) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#26 0x00007f4b8118063b in js::RunScript(JSContext*, js::RunState&) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#27 0x00007f4b81180c10 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#28 0x00007f4b818008a1 in js::jit::DoCallFallback(JSContext*, js::jit::BaselineFrame*, js::jit::ICFallbackStub*, unsigned int, JS::Value*, JS::MutableHandle<JS::Value>) ()
   from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#29 0x000005ff3197a7e4 in ?? ()
#30 0x00007f4b81f11b39 in ?? () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#31 0xfff9800000000000 in ?? ()
#32 0x000000000000006a in ?? ()
#33 0x00007ffe3e7c82c8 in ?? ()
#34 0x000005ff31980186 in ?? ()
#35 0x0000000000000002 in ?? ()
#36 0x00007ffe3e7c8328 in ?? ()
#37 0x00005a67174c0148 in ?? ()
#38 0x0000000000000004 in ?? ()
#39 0x00007ffe3e7c8290 in ?? ()
#40 0xfffe29c89b1e6190 in ?? ()
#41 0xfffe192053d2a978 in ?? ()
#42 0xfffe17966bf75c18 in ?? ()
#43 0xfffe03d000d39588 in ?? ()
#44 0xfffe0f52b43545b0 in ?? ()
#45 0xfff8800000000000 in ?? ()
#46 0x00005a67174c0148 in ?? ()
#47 0x00007ffe3e7c8370 in ?? ()
#48 0x000005ff31982677 in ?? ()
#49 0x0000000000000001 in ?? ()
#50 0xfff8800000000000 in ?? ()
#51 0xfffe0f52b43545b0 in ?? ()
#52 0xfffe03d000d39588 in ?? ()
#53 0xfffe17966bf75c18 in ?? ()
#54 0xfffe192053d2a978 in ?? ()
#55 0xfffe29c89b1e6190 in ?? ()
#56 0xfff9000000000001 in ?? ()
#57 0xfffe34e3bf0b0b10 in ?? ()
#58 0xfffe192053d2a978 in ?? ()
#59 0x000028ce99509420 in ?? ()
--Type <RET> for more, q to quit, c to continue without paging--
#60 0x00005a6714fbc76d in ?? ()
#61 0x00005a67174bffe0 in ?? ()
#62 0x000036e2103668e0 in ?? ()
#63 0x00005a67174bfec0 in ?? ()
#64 0x00005a6713e0db48 in ?? ()
#65 0x00005a6713e0db00 in ?? ()
#66 0x00005a6700000002 in ?? ()
#67 0x00007f4b811cfe01 in js::SetObject::delete_(JSContext*, JS::Value const&, bool*) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#68 0x00005a6713e0db30 in ?? ()
#69 0x00007ffe3e7c85b0 in ?? ()
#70 0x00007f4b81a9910d in EnterJit(JSContext*, js::RunState&, unsigned char*) () from /nix/store/7y0am7nli5sg48k3q4fp524xq5hlzzbs-spidermonkey-140.5.0/lib/libmozjs-140.so
#71 0x000002d0813abd35 in ?? ()
#72 0x00005a6713e0db30 in ?? ()
#73 0x00005a6713e27c40 in ?? ()
#74 0x00007ffe3e7c9e80 in ?? ()
#75 0x0000000000000000 in ?? ()
```
Stack trace from Signal Desktop when the crash occurs. Unfortunately mostly missing.

Click to view
```
           PID: 2605 (electron)
           UID: 1000 (maddy)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Wed 2026-05-06 22:48:00 AEST (15min ago)
  Command Line: /nix/store/mb6xfng7phc16qr0cqfk5pdfj7f80qpc-electron-unwrapped-41.3.0/libexec/electron/electron /nix/store/krc9rrrhrpqccdm7nm6sdxqm5x8hqi7y-signal-desktop-8.8.0/share/signal-desktop/app.asar
    Executable: /nix/store/mb6xfng7phc16qr0cqfk5pdfj7f80qpc-electron-unwrapped-41.3.0/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-signal-2605.scope
          Unit: user@1000.service
     User Unit: app-signal-2605.scope
         Slice: user-1000.slice
     Owner UID: 1000 (maddy)
       Boot ID: 295562601a0e4458ac11929942721a31
    Machine ID: fecf0a3787164b399fab7857a099b6eb
      Hostname: yzma
       Storage: /var/lib/systemd/coredump/core.electron.1000.295562601a0e4458ac11929942721a31.2605.1778071680000000.zst (truncated)
  Size on Disk: 18.9M
       Message: Process 2605 (electron) of user 1000 dumped core.

                Stack trace of thread 2605:
                #0  0x00005d00a37d66ac n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64

...

warning: failed to parse execution context from corefile: Cannot access memory at address 0x7ffc1c18ef98
Failed to read a valid object file image from memory.
Core was generated by `/nix/store/mb6xfng7phc16qr0cqfk5pdfj7f80qpc-electron-unwrapped-41.3.0/libexec/e'.
Program terminated with signal SIGTRAP, Trace/breakpoint trap.
#0  0x00005d00a37d66ac in ?? ()
--Type <RET> for more, q to quit, c to continue without paging--
[Current thread is 1 (LWP 2605)]
(gdb) bt
#0  0x00005d00a37d66ac in ?? ()
Backtrace stopped: Cannot access memory at address 0x7ffc1c188540
```
```

### Additional context

My full Gnome configuration:

```nix
{ config, pkgs, ... }:
{
  # GDM login screen
  services.displayManager.gdm.enable = true;
  services.displayManager.defaultSession = "gnome";

  # Enable the GNOME Desktop Environment.
  services.desktopManager.gnome.enable = true;

  environment.systemPackages = with pkgs; [
    gnome-tweaks
    gnomeExtensions.launch-new-instance
    gnomeExtensions.caffeine
    gnomeExtensions.appindicator
    gnomeExtensions.blur-my-shell
    gnomeExtensions.pip-on-top
    gnomeExtensions.hide-minimized
    gnomeExtensions.lock-keys
    gnomeExtensions.just-perfection
    gnomeExtensions.rounded-window-corners-reborn
    gnomeExtensions.panel-workspace-scroll
    gnomeExtensions.middle-click-to-close-in-overview
    gnomeExtensions.pano
    gnomeExtensions.wintile-windows-10-window-tiling-for-gnome
    gnomeExtensions.astra-monitor
    wl-clipboard
  ];

  # Enable KDE Connect
  programs.kdeconnect = {
    enable = true;
    package = pkgs.gnomeExtensions.gsconnect;
  };
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 25.11 (Xantusia), 25.11.10134.26ef669cffa9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/c5amx35aw0grznhkmddranpc9iya9aax-nixos-25.11/nixos`

### Notify maintainers

Sorry for pinging so many of you. I am unsure how to go about narrowing this down to a specific package, so I am just tagging maintainers of all relevant packages. Let me know if there is anything I can do to diagnose this further.

* `gnome-shell`: @bobby285271 @dasj19 @hedning @jtojnar
* `gnomeExtensions.appindicator`: @honnip 
* `signal-desktop`: @eclairevoyant @Iamanaws @marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/517307
