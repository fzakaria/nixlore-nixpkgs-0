From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: terminated by signal SIGSEGV
Date: Sat, 06 Jun 2026 22:06:30 +0000
Message-ID: <528958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528958
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Qutebrowser doesnt start and crashes with `terminated by signal SIGSEGV (Address boundary error)`

### Steps to reproduce

Launch qutebrowser

### Expected behaviour

The browser to open

### Screenshots

_No response_

### Relevant log output
```console
~ 
❯ qutebrowser --temp-basedir 
00:53:09 WARNING: Disabling GBM support to avoid issues with AMD GPUs on Wayland with Qt 6.11.0
00:53:09 WARNING: QTWEBENGINE_FORCE_USE_GBM environment variable is set and it is for debugging purposes only.
00:53:09 WARNING: GBM support is force disabled.
00:53:09 WARNING: GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
Received signal 11 SEGV_MAPERR 000000000008
#0 0x782501195da5 base::debug::CollectStackTrace()
#1 0x782501181e98 base::debug::StackTrace::StackTrace()
#2 0x78250119624a base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x782512a42790 (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6+0x4278f)
#4 0x7824c386c660 (/nix/store/bfkyl4qgipm1vpfls2cqr3kv0afgpbya-mesa-26.1.1/lib/libgallium-26.1.1.so+0xc6c65f)
#5 0x7824c2e84d1d st_texture_storage
#6 0x7824c2e6f884 _mesa_texture_storage_memory
#7 0x7824c314f9cf texstorage_memory
#8 0x7824c3150a1b _mesa_TexStorageMem2DEXT
#9 0x7824c2fb9b72 _mesa_unmarshal_TexStorageMem2DEXT
#10 0x7824c2e3d5a1 glthread_unmarshal_batch
#11 0x7824c2e3dc93 _mesa_glthread_finish
#12 0x7824c2f699bd _mesa_marshal_GenBuffers
#13 0x78250cc78ad7 QGles2Buffer::create()
#14 0x7824fa548b04 QSGBatchRenderer::Renderer::unmap()
#15 0x7824fa54b721 QSGBatchRenderer::Renderer::uploadBatch()
#16 0x7824fa55ed67 QSGBatchRenderer::Renderer::prepareRenderPass()
#17 0x7824fa561204 QSGBatchRenderer::Renderer::render()
#18 0x7824fa57834f QSGRenderer::renderScene()
#19 0x7824fa50a673 QQuickWindowPrivate::renderSceneGraph()
#20 0x782509f7e686 QQuickWidgetPrivate::render()
#21 0x782509f7e8be QQuickWidgetPrivate::renderSceneGraph()
#22 0x78251141f375 QObject::event()
#23 0x78250d3a8d2f QApplicationPrivate::notify_helper()
#24 0x78250dfb69ae sipQApplication::notify()
#25 0x7825113bb828 QCoreApplication::notifyInternal2()
#26 0x7825115b7969 QTimerInfoList::activateTimers()
#27 0x7825117129f9 timerSourceDispatch()
#28 0x782511e65c4b g_main_context_dispatch_unlocked
#29 0x782511e69218 g_main_context_iterate_unlocked.isra.0
#30 0x782511e69adf g_main_context_iteration
#31 0x782511712d0d QEventDispatcherGlib::processEvents()
#32 0x7825113c99ab QEventLoop::exec()
#33 0x7825113c4d79 QCoreApplication::exec()
#34 0x78250dfb5a17 meth_QApplication_exec
#35 0x782512f8e5f1 cfunction_call
#36 0x782512f87ac2 _PyObject_MakeTpCall.localalias
#37 0x7825131da81b _PyEval_EvalFrameDefault.localalias
#38 0x7825131ebf73 PyEval_EvalCode.localalias
#39 0x7825131f305b run_eval_code_obj
#40 0x7825131f3277 run_mod
#41 0x7825131f582e _PyRun_SimpleFileObject
#42 0x7825131f7d0e Py_RunMain.localalias
#43 0x782512a2b285 __libc_start_call_main
#44 0x782512a2b338 __libc_start_main_alias_2
#45 0x577799db7085 _start
  r8: 00005777b42b5520  r9: 0000000000000002 r10: 0000000000000000 r11: 0000000000000000
 r12: 0000000000000054 r13: 00005777b55069e0 r14: 0000000000000000 r15: 00005777b524eb50
  di: 00005777b42b5520  si: 00007fff23008f30  bp: 00007fff23008fe0  bx: 00005777b42b5520
  dx: 0000000000000000  ax: 00007824800284a0  cx: 0000000000000000  sp: 00007fff23008ed8
  ip: 00007824c386c660 efl: 0000000000010216 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000008
[end of stack trace]
fish: Job 1, 'qutebrowser --temp-basedir' terminated by signal SIGSEGV (Address boundary error)
```
### Additional context

#412280

#8965
```
~ took 6s 
❯ QT_QUICK_BACKEND=software qutebrowser
```
The above allows the browser to open

### System metadata
```
~ 
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`


~ took 5s 
❯ inxi -GSaz
System:
  Kernel: 6.18.32 arch: x86_64 bits: 64 compiler: gcc v: 15.2.0
    clocksource: tsc avail: hpet,acpi_pm
    parameters: BOOT_IMAGE=(hd0,gpt3)//kernels/sifagv75ihl32qn1y8xjl2mx2rsf05fm-linux-6.18.32-bzImage
    init=/nix/store/lviqs5l94496lqgyh2n77habbg0pxz1l-nixos-system-personal-26.05.20260523.2991645/init
    root=fstab loglevel=4 lsm=landlock,yama,bpf
  Desktop: Hyprland v: 0.55.2 tools: hypridle avail: hyprlock vt: 1 dm: Ly
    Distro: NixOS 26.05 (Yarara)
Graphics:
  Device-1: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q]
    vendor: Hewlett-Packard driver: nvidia v: 595.71.05
    alternate: nvidiafb,nouveau,nvidia_drm non-free: 550-580.xx+
    status: current (as of 2025-11; EOL~2026-12-xx) arch: Turing code: TUxxx
    process: TSMC 12nm FF built: 2018-2022 pcie: gen: 1 speed: 2.5 GT/s
    lanes: 8 link-max: gen: 4 speed: 16 GT/s lanes: 16 ports: active: none
    empty: HDMI-A-1 bus-ID: 01:00.0 chip-ID: 10de:1f9d class-ID: 0300
  Device-2: Advanced Micro Devices [AMD/ATI] Cezanne [Radeon Vega Series /
    Radeon Mobile Series] vendor: Hewlett-Packard driver: amdgpu v: kernel
    arch: GCN-5 code: Vega process: GF 14nm built: 2017-20 pcie: gen: 3
    speed: 8 GT/s lanes: 16 ports: active: eDP-1 empty: DP-1 bus-ID: 06:00.0
    chip-ID: 1002:1638 class-ID: 0300 temp: 44.0 C
  Device-3: Chicony HP Wide Vision HD Camera driver: uvcvideo type: USB
    rev: 2.0 speed: 480 Mb/s lanes: 1 mode: 2.0 bus-ID: 1-3:2 chip-ID: 04f2:b735
    class-ID: fe01 serial: <filter>
  Display: wayland server: X.org v: 1.21.1.22 with: Xwayland v: 24.1.11
    compositor: Hyprland v: 0.55.2 driver: gpu: amdgpu display-ID: 1
  Monitor-1: eDP-1 model: BOE Display 0x09f1 built: 2020 res: 1920x1080
    dpi: 137 gamma: 1.2 size: 355x200mm (13.98x7.87") diag: 407mm (16")
    ratio: 16:9 modes: max: 1920x1080 min: 640x480
  API: EGL v: 1.5 hw: drv: nvidia drv: amd radeonsi platforms: device: 0
    drv: nvidia device: 1 drv: radeonsi device: 2 drv: nvidia-drm device: 3
    drv: swrast gbm: drv: radeonsi surfaceless: drv: nvidia wayland:
    drv: radeonsi x11: drv: radeonsi
  API: OpenGL v: 4.6.0 compat-v: 4.6 vendor: amd mesa v: 26.1.1 glx-v: 1.4
    direct-render: yes renderer: AMD Radeon Graphics (radeonsi renoir ACO DRM
    3.64 6.18.32) device-ID: 1002:1638 memory: 500 MiB unified: yes
  Info: Tools: api: eglinfo,glxinfo gpu: nvidia-settings,nvidia-smi
    x11: xprop,xrandr
```
### Notify maintainers

 @rnhmjoj
 @dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528958
