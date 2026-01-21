From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ladybird: crash when any web page is loaded
Date: Wed, 21 Jan 2026 15:51:23 +0000
Message-ID: <482326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482326
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Ladybird crashes on `example.org`, even though it did not crash on simple websites before.

### Steps to reproduce

1. Open Ladybird
2. Open `example.org`

### Expected behaviour

Ladybird should not crash

### Screenshots

_No response_

### Relevant log output
```console
VERIFICATION FAILED: may_defer || !called_from_inside_function at /build/source/AK/Function.h:283
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-core.so.0 Core::Notifier::~Notifier() 0xe4) [0x7f0f347ce354]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-ipc.so.0 IPC::TransportSocket::~TransportSocket() 0x61e) [0x7f0f3666ac9e]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-ipc.so.0 IPC::ConnectionBase::~ConnectionBase() 0x83) [0x7f0f36658f83]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-webview.so.0 WebView::WebContentClient::~WebContentClient() 0x11) [0x7f0f35d3e681]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-ipc.so.0(+0x17c49) [0x7f0f36668c49]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-core.so.0 Core::Notifier::event(Core::Event&) 0x61) [0x7f0f347ce5e1]
/home/suhr/.nix-profile/bin/Ladybird(+0x3b515) [0x56094b132515]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6(+0x22db09) [0x7f0f3422db09]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QSocketNotifier::activated(QSocketDescriptor, QSocketNotifier::Type, QSocketNotifier::QPrivateSignal) 0x63) [0x7f0f3423d533]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QSocketNotifier::event(QEvent*) 0x10b) [0x7f0f3423dd2b]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Widgets.so.6 QApplicationPrivate::notify_helper(QObject*, QEvent*) 0x8f) [0x7f0f35fa628f]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QCoreApplication::notifyInternal2(QObject*, QEvent*) 0x168) [0x7f0f341be6a8]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6(+0x4fd34d) [0x7f0f344fd34d]
/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0(+0x6282b) [0x7f0f2fbb182b]
/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0(+0x65e08) [0x7f0f2fbb4e08]
/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f0f2fbb56af]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) 0x5d) [0x7f0f344fc10d]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) 0x1ab) [0x7f0f341cc1eb]
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/libQt6Core.so.6 QCoreApplication::exec() 0xa9) [0x7f0f341c7599]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-core.so.0 Core::EventLoop::exec() 0x53) [0x7f0f347c2043]
/nix/store/4b1y293pv6slcz0n4p33xijra327pf16-ladybird-0-unstable-2026-01-11/bin/../lib/liblagom-webview.so.0 WebView::Application::execute() 0x55) [0x7f0f35c70a25]
/home/suhr/.nix-profile/bin/Ladybird(+0x2dd9a) [0x56094b124d9a]
/home/suhr/.nix-profile/bin/Ladybird(main+0x12e) [0x56094b11aa1e]
/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6(+0x2a4c5) [0x7f0f2fe2a4c5]
/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x88) [0x7f0f2fe2a578]
/home/suhr/.nix-profile/bin/Ladybird(+0x23b35) [0x56094b11ab35]
4089.013 WebContent(15716): Failed to receive message_id: 47
4089.013 WebContent(15716): WebContent client disconnected during DidRequestCookie. Exiting peacefully.
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #6:1:1]
 1 │ Ladybird
   · ────┬───
   ·     ╰── core dumped with SIGILL (4)
   ╰────
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.203f2dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/store/fn65sjd7khah5bacxpi7ja6dwcbi9k8h-source`

### Notify maintainers

@fgaz @06kellyjac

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482326
