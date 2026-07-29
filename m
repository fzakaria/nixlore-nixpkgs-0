From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: crash when mouse pointer is "cell" because qtwebengine is built with debug assertions
Date: Wed, 29 Jul 2026 07:04:56 +0000
Message-ID: <546985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546985
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

the qtwebengine inside qutebrowser crashes when the mouse pointer is "cell". This is due to the fact that qtwebengine is built with is_official_build=false, which turns unexpected conditions into hard crashes. Official builds can be obtained by not building with  "-DQT_FEATURE_webengine_sanitizer=ON"

### Steps to reproduce

on top of 624af665418d3c65d544145b4d34ad696439570e,
```
result/bin/qutebrowser --temp-basedir https://codepen.io/saas/pen/yVgGbr
```
then hover on the `cell` pointer.

### Expected behaviour

no crash

### Screenshots

https://github.com/user-attachments/assets/0659562a-3c76-43e8-a6af-425ad3e29cad

### Relevant log output
```console
08:56:35 WARNING: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
[298150:298150:0729/085638.037289:FATAL:/base/resource/resource_bundle.cc:232] NOTREACHED hit. Unable to load bitmap image with id 47562, scale=1
#0 0x771a9afba425 base::debug::CollectStackTrace()
#1 0x771a9afa6598 base::debug::StackTrace::StackTrace()
#2 0x771a9ae9983e logging::LogMessage::Flush()
#3 0x771a9ae9aa5b logging::LogMessage::~LogMessage()
#4 0x771a9ae9c50f logging::(anonymous namespace)::NotReachedLogMessage::~NotReachedLogMessage()
#5 0x771a9ae9d5f3 logging::CheckError::~CheckError()
#6 0x771a9c328242 ui::ResourceBundle::BitmapImageSource::GetImageForScale()
#7 0x771a9c35c3b0 gfx::internal::ImageSkiaStorage::FindRepresentation()
#8 0x771a9c35cf21 gfx::internal::ImageSkiaStorage::ImageSkiaStorage()
#9 0x771a9c35cff8 gfx::ImageSkia::ImageSkia()
#10 0x771a9c32a10f ui::ResourceBundle::CreateImageSkia()
#11 0x771a9c32a25c ui::ResourceBundle::GetImageNamed()
#12 0x771a9c32a399 ui::ResourceBundle::GetImageSkiaNamed()
#13 0x771a9580b5a2 QtWebEngineCore::RenderWidgetHostViewQt::updateCursorFromResource()
#14 0x771a9580b8b8 QtWebEngineCore::RenderWidgetHostViewQt::DisplayCursor()
#15 0x771a972d4763 blink::mojom::WidgetHostStubDispatch::Accept()
#16 0x771a9b9d9d4b mojo::InterfaceEndpointClient::HandleValidatedMessage()
#17 0x771a9b9db83e mojo::MessageDispatcher::Accept()
#18 0x771a9b9d99cc mojo::InterfaceEndpointClient::HandleIncomingMessage()
#19 0x771a9bda7dc9 IPC::ChannelAssociatedGroupController::AcceptOnEndpointThread()
#20 0x771a9bda39c4 base::internal::Invoker<>::RunOnce()
#21 0x771a9af3210b base::TaskAnnotator::RunTaskImpl()
#22 0x771a9af58d6a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
#23 0x771a9af59d3a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
#24 0x771a9572407a std::_Function_handler<>::_M_invoke()
#25 0x771aab4242f5 QObject::event()
#26 0x771aa73a9eaf QApplicationPrivate::notify_helper()
#27 0x771aa7fb855e sipQApplication::notify()
#28 0x771aab3c0318 QCoreApplication::notifyInternal2()
#29 0x771aab3c41e9 QCoreApplicationPrivate::sendPostedEvents()
#30 0x771aab71612f postEventSourceDispatch()
#31 0x771aab100c0b g_main_context_dispatch_unlocked
#32 0x771aab1041d8 g_main_context_iterate_unlocked.isra.0
#33 0x771aab104a9f g_main_context_iteration
#34 0x771aab7155ed QEventDispatcherGlib::processEvents()
#35 0x771aab3ce4ab QEventLoop::exec()
#36 0x771aab3c9879 QCoreApplication::exec()
#37 0x771aa7fb75c7 meth_QApplication_exec
#38 0x771abab90a75 cfunction_call.lto_priv.0
#39 0x771abab0adfc _PyObject_MakeTpCall.localalias.lto_priv.0
#40 0x771abacb06c8 _PyEval_EvalFrameDefault.localalias.lto_priv.0
#41 0x771abacbdd75 _PyEval_Vector.constprop.0
#42 0x771abaca7369 PyEval_EvalCode.localalias.lto_priv.0
#43 0x771abad64097 run_mod.lto_priv.0
#44 0x771abad5dd61 _PyRun_SimpleFileObject
#45 0x771abad9ebd1 Py_RunMain.localalias
#46 0x771abad9ee33 Py_BytesMain
#47 0x771aba62b285 __libc_start_call_main
#48 0x771aba62b338 __libc_start_main_alias_2
#49 0x5dec30b20085 _start
Task trace:
#0 0x771a9bdac2a9 IPC::ChannelAssociatedGroupController::Accept()
#1 0x771a9ba02de1 mojo::SimpleWatcher::Context::CallNotify()

Received signal 6
#0 0x771a9afba425 base::debug::CollectStackTrace()
#1 0x771a9afa6598 base::debug::StackTrace::StackTrace()
#2 0x771a9afba8ca base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x771aba6422a0 (/nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6+0x4229f)
#4 0x771aba69eecc __pthread_kill_implementation
#5 0x771aba64216e __GI_raise
#6 0x771aba629350 __GI_abort
#7 0x771a9567442a logging::LogMessage::HandleFatal()
#8 0x771a9ae99a36 logging::LogMessage::Flush()
#9 0x771a9ae9aa5b logging::LogMessage::~LogMessage()
#10 0x771a9ae9c50f logging::(anonymous namespace)::NotReachedLogMessage::~NotReachedLogMessage()
#11 0x771a9ae9d5f3 logging::CheckError::~CheckError()
#12 0x771a9c328242 ui::ResourceBundle::BitmapImageSource::GetImageForScale()
#13 0x771a9c35c3b0 gfx::internal::ImageSkiaStorage::FindRepresentation()
#14 0x771a9c35cf21 gfx::internal::ImageSkiaStorage::ImageSkiaStorage()
#15 0x771a9c35cff8 gfx::ImageSkia::ImageSkia()
#16 0x771a9c32a10f ui::ResourceBundle::CreateImageSkia()
#17 0x771a9c32a25c ui::ResourceBundle::GetImageNamed()
#18 0x771a9c32a399 ui::ResourceBundle::GetImageSkiaNamed()
#19 0x771a9580b5a2 QtWebEngineCore::RenderWidgetHostViewQt::updateCursorFromResource()
#20 0x771a9580b8b8 QtWebEngineCore::RenderWidgetHostViewQt::DisplayCursor()
#21 0x771a972d4763 blink::mojom::WidgetHostStubDispatch::Accept()
#22 0x771a9b9d9d4b mojo::InterfaceEndpointClient::HandleValidatedMessage()
#23 0x771a9b9db83e mojo::MessageDispatcher::Accept()
#24 0x771a9b9d99cc mojo::InterfaceEndpointClient::HandleIncomingMessage()
#25 0x771a9bda7dc9 IPC::ChannelAssociatedGroupController::AcceptOnEndpointThread()
#26 0x771a9bda39c4 base::internal::Invoker<>::RunOnce()
#27 0x771a9af3210b base::TaskAnnotator::RunTaskImpl()
#28 0x771a9af58d6a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
#29 0x771a9af59d3a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
#30 0x771a9572407a std::_Function_handler<>::_M_invoke()
#31 0x771aab4242f5 QObject::event()
#32 0x771aa73a9eaf QApplicationPrivate::notify_helper()
#33 0x771aa7fb855e sipQApplication::notify()
#34 0x771aab3c0318 QCoreApplication::notifyInternal2()
#35 0x771aab3c41e9 QCoreApplicationPrivate::sendPostedEvents()
#36 0x771aab71612f postEventSourceDispatch()
#37 0x771aab100c0b g_main_context_dispatch_unlocked
#38 0x771aab1041d8 g_main_context_iterate_unlocked.isra.0
#39 0x771aab104a9f g_main_context_iteration
#40 0x771aab7155ed QEventDispatcherGlib::processEvents()
#41 0x771aab3ce4ab QEventLoop::exec()
#42 0x771aab3c9879 QCoreApplication::exec()
#43 0x771aa7fb75c7 meth_QApplication_exec
#44 0x771abab90a75 cfunction_call.lto_priv.0
#45 0x771abab0adfc _PyObject_MakeTpCall.localalias.lto_priv.0
#46 0x771abacb06c8 _PyEval_EvalFrameDefault.localalias.lto_priv.0
#47 0x771abacbdd75 _PyEval_Vector.constprop.0
#48 0x771abaca7369 PyEval_EvalCode.localalias.lto_priv.0
#49 0x771abad64097 run_mod.lto_priv.0
#50 0x771abad5dd61 _PyRun_SimpleFileObject
#51 0x771abad9ebd1 Py_RunMain.localalias
#52 0x771abad9ee33 Py_BytesMain
#53 0x771aba62b285 __libc_start_call_main
#54 0x771aba62b338 __libc_start_main_alias_2
#55 0x5dec30b20085 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000000 r11: 0000000000000246
 r12: 0000000000000091 r13: 00007fff9b3adf40 r14: 0000000000000006 r15: 0000000000000c42
  di: 0000000000048ca6  si: 0000000000048ca6  bp: 00007fff9b3ac8c0  bx: 0000000000048ca6
  dx: 0000000000000006  ax: 0000000000000000  cx: 0000771aba69eecc  sp: 00007fff9b3ac880
  ip: 0000771aba69eecc efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
zsh: abort (core dumped)  result/bin/qutebrowser --temp-basedir https://codepen.io/saas/pen/yVgGbr
```
### Additional context

will open a PR fixing this shortly

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.6200.8623c4c20aa4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/4z2x62dnq226vn127ma782i0m8qcapj2-nixos-26.05/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546985
