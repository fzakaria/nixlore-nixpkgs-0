From: "theEpicjosh" <theEpicjosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: ebook-edit and ebook-viewer do not run
Date: Wed, 24 Sep 2025 00:30:13 +0000
Message-ID: <445670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445670
X-GitHub-Login: theEpicjosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On Calibre, I cannot run the `ebook-edit` and `ebook-viewer` commands, neither can I click the buttons "View" and "Edit book" on the Calibre program.

### Steps to reproduce

1. Download the calibre package.
2. Get an .epub file, the universal ebook format (archive.org has a couple).
3. Click on "View". Nothing happens.
4. Click on "Edit book". Nothing happens.

5. For further conformation, open a termainal and run `ebook-viewer`. See stack trace.
6. Then run, `ebook-edit`. See stack trace.

### Expected behaviour

The sub-programs "ebook-edit" and "ebook-viewer" would run without any problem.

### Screenshots

_No response_

### Relevant log output

```console
ebook-edit:

GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
GLX: Failed to find frame buffer configuration.
Received signal 6
#0 0x7f7993c4a545 base::debug::CollectStackTrace()
#1 0x7f7993c2dc86 base::debug::StackTrace::StackTrace()
#2 0x7f7993c4ad39 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7f79b20419c0 (/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6+0x419bf)
#4 0x7f79b209cf3c __pthread_kill_implementation
#5 0x7f79b204190e __GI_raise
#6 0x7f79b2028942 __GI_abort
#7 0x7f79a06d4311 qAbort()
#8 0x7f79a0729288 qt_message()
#9 0x7f79a06d592b QMessageLogger::fatal()
#10 0x7f798ebc2127 GLXHelper::GLXHelper()
#11 0x7f798ecc8392 GLXHelper::instance()
#12 0x7f798ed3dc46 QtWebEngineCore::SurfaceFactoryQt::SupportsNativePixmaps()
#13 0x7f798ee4316a ui::(anonymous namespace)::OzonePlatformQt::InitializeUI()
#14 0x7f798fc86e20 ui::OzonePlatform::InitializeForUI()
#15 0x7f7995241eb9 aura::Env::Init()
#16 0x7f7995241ff7 aura::Env::CreateInstance()
#17 0x7f7991e6cd92 content::BrowserMainLoop::InitializeToolkit()
#18 0x7f7991e714f1 content::BrowserMainRunnerImpl::Initialize()
#19 0x7f798ed90302 QtWebEngineCore::WebEngineContext::WebEngineContext()
#20 0x7f798ed91f0c QtWebEngineCore::WebEngineContext::current()
#21 0x7f798ed06b7d QtWebEngineCore::ProfileAdapter::globalQObjectRoot()
#22 0x7f7993b1492a QWebEngineProfile::defaultProfile()
#23 0x7f799c60f395 meth_QWebEngineProfile_defaultProfile
#24 0x7f79b26754b0 cfunction_call
#25 0x7f79b2583446 _PyObject_MakeTpCall.localalias
#26 0x7f79b27c3182 _PyEval_EvalFrameDefault.localalias
#27 0x7f79b27d4b67 PyEval_EvalCode.localalias
#28 0x7f79b27dbcea run_eval_code_obj
#29 0x7f79b27dbf27 run_mod
#30 0x7f79b27de3b5 _PyRun_SimpleFileObject
#31 0x7f79b27e0ae8 Py_RunMain.localalias
#32 0x7f79b202a4d8 __libc_start_call_main
#33 0x7f79b202a59b __libc_start_main_alias_2
#34 0x000000401075 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007f79b2b3a740 r13: 00007ffc7c6bdba0 r14: 0000000000000006 r15: 00000000094bbf40
  di: 0000000000064211  si: 0000000000064211  bp: 00007ffc7c6bda90  bx: 0000000000064211
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007f79b209cf3c  sp: 00007ffc7c6bda50
  ip: 00007f79b209cf3c efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
[1]    410129 abort (core dumped)  ebook-edit

ebook-viewer:

GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
GLX: Failed to find frame buffer configuration.
Received signal 6
#0 0x7f2f7944a545 base::debug::CollectStackTrace()
#1 0x7f2f7942dc86 base::debug::StackTrace::StackTrace()
#2 0x7f2f7944ad39 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7f2f990419c0 (/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6+0x419bf)
#4 0x7f2f9909cf3c __pthread_kill_implementation
#5 0x7f2f9904190e __GI_raise
#6 0x7f2f99028942 __GI_abort
#7 0x7f2f874d4311 qAbort()
#8 0x7f2f87529288 qt_message()
#9 0x7f2f874d592b QMessageLogger::fatal()
#10 0x7f2f743c2127 GLXHelper::GLXHelper()
#11 0x7f2f744c8392 GLXHelper::instance()
#12 0x7f2f7453dc46 QtWebEngineCore::SurfaceFactoryQt::SupportsNativePixmaps()
#13 0x7f2f7464316a ui::(anonymous namespace)::OzonePlatformQt::InitializeUI()
#14 0x7f2f75486e20 ui::OzonePlatform::InitializeForUI()
#15 0x7f2f7aa41eb9 aura::Env::Init()
#16 0x7f2f7aa41ff7 aura::Env::CreateInstance()
#17 0x7f2f7766cd92 content::BrowserMainLoop::InitializeToolkit()
#18 0x7f2f776714f1 content::BrowserMainRunnerImpl::Initialize()
#19 0x7f2f74590302 QtWebEngineCore::WebEngineContext::WebEngineContext()
#20 0x7f2f74591f0c QtWebEngineCore::WebEngineContext::current()
#21 0x7f2f74506b7d QtWebEngineCore::ProfileAdapter::globalQObjectRoot()
#22 0x7f2f7931492a QWebEngineProfile::defaultProfile()
#23 0x7f2f81eba395 meth_QWebEngineProfile_defaultProfile
#24 0x7f2f996754b0 cfunction_call
#25 0x7f2f99583446 _PyObject_MakeTpCall.localalias
#26 0x7f2f997c3182 _PyEval_EvalFrameDefault.localalias
#27 0x7f2f997d4b67 PyEval_EvalCode.localalias
#28 0x7f2f997dbcea run_eval_code_obj
#29 0x7f2f997dbf27 run_mod
#30 0x7f2f997de3b5 _PyRun_SimpleFileObject
#31 0x7f2f997e0ae8 Py_RunMain.localalias
#32 0x7f2f9902a4d8 __libc_start_call_main
#33 0x7f2f9902a59b __libc_start_main_alias_2
#34 0x000000401075 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007f2f99b14740 r13: 00007ffdd4f240d0 r14: 0000000000000006 r15: 000000002ce58f60
  di: 000000000006423b  si: 000000000006423b  bp: 00007ffdd4f23fc0  bx: 000000000006423b
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007f2f9909cf3c  sp: 00007ffdd4f23f80
  ip: 00007f2f9909cf3c efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
[1]    410171 abort (core dumped)  ebook-viewer
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos-24.11, nixpkgs"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@pSub 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445670
