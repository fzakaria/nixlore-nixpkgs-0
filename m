From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre-8.4.0 freezes with unrarSupport=true during installCheckPhase
Date: Wed, 13 Aug 2025 04:42:27 +0000
Message-ID: <428438.c3182154613@nixpkgs.nixlore.dev>
In-Reply-To: <428438@nixpkgs.nixlore.dev>
References: <428438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428438#issuecomment-3182154613
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey 👋 can you rerun using `--print-build-logs` flag? I have a similar problem. Although I'm not overwriting any attribute. My stacktrace is something like this:
```
calibre> test_remove_accents (calibre.utils.icu_test.TestICU.test_remove_accents) ... ok [0.0 s]
calibre> test_roundtrip (calibre.utils.icu_test.TestICU.test_roundtrip)
calibre> Test roundtripping ... ok [0.0 s]
calibre> test_sorting (calibre.utils.icu_test.TestICU.test_sorting)
calibre> Test the various sorting APIs ... ok [0.0 s]
calibre> test_split_into_sentences (calibre.utils.icu_test.TestICU.test_split_into_sentences) ... ok [0.0 s]
calibre> test_recipe_browser_qt (calibre.scraper.test_fetch_backend.TestFetchBackend.test_recipe_browser_qt) ... Fontconfig error: Cannot load default config file: No such file: (null)
calibre> ok [0.7 s]
calibre> test_recipe_browser_webengine (calibre.scraper.test_fetch_backend.TestFetchBackend.test_recipe_browser_webengine) ... QRhiGles2: Failed to create temporary context
calibre> QRhiGles2: Failed to create context
calibre> This plugin does not support createPlatformVulkanInstance
calibre> QVulkanInstance: Failed to initialize Vulkan
calibre> Unable to detect GPU vendor.
calibre> [18859:18871:0813/042946.579257:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
calibre> Fontconfig error: Cannot load default config file: No such file: (null)
calibre> [18859:18877:0813/042946.581606:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [18859:18877:0813/042946.581624:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [18859:18877:0813/042946.581630:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
calibre> [18859:18877:0813/042946.581655:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [18859:18877:0813/042946.581662:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [18859:18877:0813/042946.581666:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
calibre> [18859:18877:0813/042946.581670:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
calibre> [18859:18877:0813/042946.581675:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
calibre> [18859:18877:0813/042946.581756:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [18859:18877:0813/042946.581763:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [18859:18877:0813/042946.581767:ERROR:gl_display.cc(767)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
calibre> [18859:18877:0813/042946.581782:ERROR:angle_platform_impl.cc(44)] Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> ERR: Display.cpp:1083 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
calibre> [18859:18877:0813/042946.581788:ERROR:gl_display.cc(497)] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
calibre> [18859:18877:0813/042946.581792:ERROR:gl_display.cc(767)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
calibre> [18859:18877:0813/042946.581797:ERROR:gl_display.cc(801)] Initialization of all EGL display types failed.
calibre> [18859:18877:0813/042946.581800:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
calibre> GLOzone not found for unknown
calibre> Received signal 6
calibre> #0 0x7fffe6e51a85 base::debug::CollectStackTrace()
calibre> #1 0x7fffe6e351c6 base::debug::StackTrace::StackTrace()
calibre> #2 0x7fffe6e52279 base::debug::(anonymous namespace)::StackDumpSignalHandler()
calibre> #3 0x7ffff74419c0 (/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6+0x419bf)
calibre> #4 0x7ffff749cf3c __pthread_kill_implementation
calibre> #5 0x7ffff744190e __GI_raise
calibre> #6 0x7ffff7428942 __GI_abort
calibre> #7 0x7ffff16d43b3 qAbort()
calibre> #8 0x7ffff1729518 qt_message()
calibre> #9 0x7ffff16d59cb QMessageLogger::fatal()
calibre> #10 0x7fffe1f41862 QtWebEngineCore::SurfaceFactoryQt::GetGLOzone()
calibre> #11 0x7fffe86648cf gl::init::CreateGLContext()
calibre> #12 0x7fffe924cadd gpu::GpuChannelManager::GetSharedContextState()
calibre> #13 0x7fffe925b752 gpu::SharedImageStub::Initialize()
calibre> #14 0x7fffe925ba77 gpu::SharedImageStub::Create()
calibre> #15 0x7fffe92411a6 gpu::GpuChannel::CreateSharedImageStub()
calibre> #16 0x7fffe9243f1f gpu::GpuChannel::Create()
calibre> #17 0x7fffe9248cc0 gpu::GpuChannelManager::EstablishChannel()
calibre> #18 0x7fffe959a1a7 viz::GpuServiceImpl::EstablishGpuChannel()
calibre> #19 0x7fffe9591429 base::internal::Invoker<>::RunOnce()
calibre> #20 0x7fffe6dbf345 base::TaskAnnotator::RunTaskImpl()
calibre> #21 0x7fffe6de87e0 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()
calibre> #22 0x7fffe6de998f base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()
calibre> #23 0x7fffe6d5d9ec base::MessagePumpDefault::Run()
calibre> #24 0x7fffe6de7a3a base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::Run()
calibre> #25 0x7fffe6d98c29 base::RunLoop::Run()
calibre> #26 0x7fffe6e0fb9c base::Thread::ThreadMain()
calibre> #27 0x7fffe6e2e6e9 base::(anonymous namespace)::ThreadFunc()
calibre> #28 0x7ffff749af08 start_thread
calibre> #29 0x7ffff75230ac __clone3
calibre>   r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
calibre>  r12: 00007fffb67fc6c0 r13: 00007fffb67fa3d0 r14: 0000000000000006 r15: 00007fffef16b570
calibre>   di: 00000000000049ab  si: 00000000000049bd  bp: 00007fffb67fa2d0  bx: 00000000000049bd
calibre>   dx: 0000000000000006  ax: 0000000000000000  cx: 00007ffff749cf3c  sp: 00007fffb67fa290
calibre>   ip: 00007ffff749cf3c efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
calibre>  trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
calibre> [end of stack trace]
```
There's already [someone](https://github.com/NixOS/nixpkgs/issues/420293#issuecomment-3069821367) with the same problem
