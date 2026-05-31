From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collabora-desktop: Spreadsheet crash
Date: Sun, 31 May 2026 17:11:17 +0000
Message-ID: <526426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526426
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Crashes upon selecting new spreadsheet.

$ coda-qt
[42140:42140:0601/010936.997605:FATAL:/base/resource/resource_bundle.cc:232] NOTREACHED hit. Unable to load bitmap image with id 47562, scale=1
#0 0x7d92bd144da5 base::debug::CollectStackTrace()
#1 0x7d92bd130e98 base::debug::StackTrace::StackTrace()
#2 0x7d92bd023c3e logging::LogMessage::Flush()
#3 0x7d92bd024e9b logging::LogMessage::~LogMessage()
#4 0x7d92bd02694f logging::(anonymous namespace)::NotReachedLogMessage::~NotReachedLogMessage()
#5 0x7d92bd027a33 logging::CheckError::~CheckError()
#6 0x7d92be4b61d2 ui::ResourceBundle::BitmapImageSource::GetImageForScale()
#7 0x7d92be4ea330 gfx::internal::ImageSkiaStorage::FindRepresentation()
#8 0x7d92be4eaea1 gfx::internal::ImageSkiaStorage::ImageSkiaStorage()
#9 0x7d92be4eaf78 gfx::ImageSkia::ImageSkia()
#10 0x7d92be4b80af ui::ResourceBundle::CreateImageSkia()
#11 0x7d92be4b81fc ui::ResourceBundle::GetImageNamed()
#12 0x7d92be4b8339 ui::ResourceBundle::GetImageSkiaNamed()
#13 0x7d92b79aa642 QtWebEngineCore::RenderWidgetHostViewQt::updateCursorFromResource()
#14 0x7d92b79aa948 QtWebEngineCore::RenderWidgetHostViewQt::DisplayCursor()
#15 0x7d92b945c993 blink::mojom::WidgetHostStubDispatch::Accept()
#16 0x7d92bdb6654b mojo::InterfaceEndpointClient::HandleValidatedMessage()
#17 0x7d92bdb6805e mojo::MessageDispatcher::Accept()
#18 0x7d92bdb6619c mojo::InterfaceEndpointClient::HandleIncomingMessage()
#19 0x7d92bdf3518f IPC::ChannelAssociatedGroupController::AcceptOnEndpointThread()
#20 0x7d92bdf30d44 base::internal::Invoker<>::RunOnce()
#21 0x7d92bd0bc4d4 base::TaskAnnotator::RunTaskImpl()
#22 0x7d92bd0e32dd base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
#23 0x7d92bd0e431a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
#24 0x7d92b78c70ba std::_Function_handler<>::_M_invoke()
#25 0x7d92b3f0d375 QObject::event()
#26 0x7d92b51bfd2f QApplicationPrivate::notify_helper()
#27 0x7d92b3ea9828 QCoreApplication::notifyInternal2()
#28 0x7d92b3ead6e9 QCoreApplicationPrivate::sendPostedEvents()
#29 0x7d92b420184f postEventSourceDispatch()
#30 0x7d92b2037c4b g_main_context_dispatch_unlocked
#31 0x7d92b203b218 g_main_context_iterate_unlocked.isra.0
#32 0x7d92b203badf g_main_context_iteration
#33 0x7d92b4200d0d QEventDispatcherGlib::processEvents()
#34 0x7d92b3eb79ab QEventLoop::exec()
#35 0x7d92b3eb2d79 QCoreApplication::exec()
#36 0x5b3afb644b43 main
#37 0x7d92b2dd4285 __libc_start_call_main
#38 0x7d92b2dd4338 __libc_start_main_alias_2
#39 0x5b3afb649df5 _start
Task trace:
#0 0x7d92bdf39689 IPC::ChannelAssociatedGroupController::Accept()
#1 0x7d92bdb8f621 mojo::SimpleWatcher::Context::CallNotify()

Unspecified Application Error

### Steps to reproduce

1. Open collabora
2. Click new spreadsheet
3. Wait

### Expected behaviour

No crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@phanirithvij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526426
