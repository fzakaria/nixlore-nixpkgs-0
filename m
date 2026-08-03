From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 06:24:08 +0000
Message-ID: <548583.c5163025372@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5163025372
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> opencv4 was changed to build with full ffmpeg only when used with MLT dependent packages(see #524863) removing the override may break some packages where opencv4 needs mlt's provided ffmpeg libs in the build closure. What was failing in MLT with that in place?

Shotcut would crash due to duplicate opencv with the override, since you would have one with different ffmpeg and regular one pulled in by frei0r:
```
❯ nix run .#shotcut
warning: Git tree '/Users/mina/Documents/git/nixpkgs' is dirty
objc[23035]: Class AVFFrameReceiver is implemented in both /nix/store/ws89q4gvqc25mzpcq3vdkqq5ffjhr2lz-ffmpeg-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x11a5c83a8) and /nix/store/5vpyh7ja75bh623dwyc2jy5m7akcd41p-ffmpeg-headless-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x12a14c3a8). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23035]: Class AVFAudioReceiver is implemented in both /nix/store/ws89q4gvqc25mzpcq3vdkqq5ffjhr2lz-ffmpeg-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x11a5c83f8) and /nix/store/5vpyh7ja75bh623dwyc2jy5m7akcd41p-ffmpeg-headless-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x12a14c3f8). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23035]: Class CaptureDelegate is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_videoio.4.13.0.dylib (0x117ac4848) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_videoio.4.13.0.dylib (0x12afb8848). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23035]: Class CVWindow is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x104c3cb28) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12a420b28). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23035]: Class CVView is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x104c3cb50) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12a420b50). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23035]: Class CVSlider is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x104c3cb78) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12a420b78). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
E0000 00:00:1785737299.839251 10915322 descriptor_database.cc:683] File already exists in database: opencv-caffe.proto
F0000 00:00:1785737299.840411 10915322 descriptor.cc:2531] Check failed: GeneratedDatabase()->Add(encoded_file_descriptor, size) 
*** Check failure stack trace: ***
    @        0x117a09d64  absl::lts_20260107::log_internal::LogMessage::Flush()
    @        0x11a6c707c  google::protobuf::DescriptorPool::InternalAddGeneratedFile()
    @        0x11a784d54  google::protobuf::internal::AddDescriptors()
    @        0x1866d0e30  ___ZZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateEENK3$_0clEv_block_invoke
    @        0x1866dc114  ___ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv_block_invoke.204
    @        0x186712860  ___ZNK6mach_o12UnsafeHeader14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoERbE_block_invoke
    @        0x18670f394  mach_o::UnsafeHeader::forEachLoadCommand()
    @        0x186710c3c  mach_o::UnsafeHeader::forEachSection()
    @        0x1866dbc08  dyld3::MachOAnalyzer::forEachInitializer()
    @        0x1866cb7d4  dyld4::Loader::findAndRunAllInitializers()
    @        0x1866c440c  dyld4::JustInTimeLoader::runInitializers()
    @        0x1866cbef0  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866d0ec8  dyld4::Loader::runInitializersBottomUpPlusUpwardLinks()::$_0::operator()()
    @        0x1866cc1d8  dyld4::Loader::runInitializersBottomUpPlusUpwardLinks()
    @        0x18669c2ac  dyld4::APIs::dlopen_from()::$_0::operator()()
    @        0x18668ffe4  dyld4::APIs::dlopen_from()
    @        0x18668fae4  dyld4::APIs::dlopen()
    @        0x1278bbd18  mlt_register
    @        0x1012cbd7c  mlt_repository_init
    @        0x1012b0414  mlt_factory_init
    @        0x100c89398  Mlt::Factory::init()
    @        0x100623000  Mlt::Controller::Controller()
    @        0x100729ef8  Mlt::VideoWidget::VideoWidget()
    @        0x10062364c  Mlt::Controller::singleton()
    @        0x1006a6db4  Player::Player()
    @        0x1005d8de0  MainWindow::setupAndConnectPlayerWidget()
    @        0x1005d2004  MainWindow::MainWindow()
    @        0x1005ebf00  MainWindow::singleton()
    @        0x1005cc504  main
    @        0x1866a3e00  start
objc[23038]: Class AVFFrameReceiver is implemented in both /nix/store/ws89q4gvqc25mzpcq3vdkqq5ffjhr2lz-ffmpeg-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x1249583a8) and /nix/store/5vpyh7ja75bh623dwyc2jy5m7akcd41p-ffmpeg-headless-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x12ad643a8). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23038]: Class AVFAudioReceiver is implemented in both /nix/store/ws89q4gvqc25mzpcq3vdkqq5ffjhr2lz-ffmpeg-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x1249583f8) and /nix/store/5vpyh7ja75bh623dwyc2jy5m7akcd41p-ffmpeg-headless-8.1.2-lib/lib/libavdevice.62.3.102.dylib (0x12ad643f8). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23038]: Class CaptureDelegate is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_videoio.4.13.0.dylib (0x121e54848) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_videoio.4.13.0.dylib (0x12bd80848). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23038]: Class CVWindow is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x105c34b28) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12aeccb28). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23038]: Class CVView is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x105c34b50) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12aeccb50). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[23038]: Class CVSlider is implemented in both /nix/store/mmk2bg2xp5r7r4p1nfswsm34kwi5cahi-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x105c34b78) and /nix/store/404m54xznjdpk1jgki63vk38cmydg47d-opencv-4.13.0/lib/libopencv_highgui.4.13.0.dylib (0x12aeccb78). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
E0000 00:00:1785737301.858059 10915429 descriptor_database.cc:683] File already exists in database: opencv-caffe.proto
F0000 00:00:1785737301.858135 10915429 descriptor.cc:2531] Check failed: GeneratedDatabase()->Add(encoded_file_descriptor, size) 
*** Check failure stack trace: ***
    @        0x10d7d9d64  absl::lts_20260107::log_internal::LogMessage::Flush()
    @        0x124af307c  google::protobuf::DescriptorPool::InternalAddGeneratedFile()
    @        0x124bb0d54  google::protobuf::internal::AddDescriptors()
    @        0x1866d0e30  ___ZZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateEENK3$_0clEv_block_invoke
    @        0x1866dc114  ___ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv_block_invoke.204
    @        0x186712860  ___ZNK6mach_o12UnsafeHeader14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoERbE_block_invoke
    @        0x18670f394  mach_o::UnsafeHeader::forEachLoadCommand()
    @        0x186710c3c  mach_o::UnsafeHeader::forEachSection()
    @        0x1866dbc08  dyld3::MachOAnalyzer::forEachInitializer()
    @        0x1866cb7d4  dyld4::Loader::findAndRunAllInitializers()
    @        0x1866c440c  dyld4::JustInTimeLoader::runInitializers()
    @        0x1866cbef0  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866cbde4  dyld4::Loader::runInitializersBottomUp()
    @        0x1866d0ec8  dyld4::Loader::runInitializersBottomUpPlusUpwardLinks()::$_0::operator()()
    @        0x1866cc1d8  dyld4::Loader::runInitializersBottomUpPlusUpwardLinks()
    @        0x18669c2ac  dyld4::APIs::dlopen_from()::$_0::operator()()
    @        0x18668ffe4  dyld4::APIs::dlopen_from()
    @        0x18668fae4  dyld4::APIs::dlopen()
    @        0x1284e7d18  mlt_register
    @        0x1018bbd7c  mlt_repository_init
    @        0x1018a0414  mlt_factory_init
    @        0x101725398  Mlt::Factory::init()
    @        0x1010bf000  Mlt::Controller::Controller()
    @        0x1011c5ef8  Mlt::VideoWidget::VideoWidget()
    @        0x1010bf64c  Mlt::Controller::singleton()
    @        0x101142db4  Player::Player()
    @        0x101074de0  MainWindow::setupAndConnectPlayerWidget()
    @        0x10106e004  MainWindow::MainWindow()
    @        0x101087f00  MainWindow::singleton()
    @        0x101068504  main
    @        0x1866a3e00  start
```

Are you suggesting it might be better to make sure shotcut inherits the same opencv always? Currently its still pulling in opencv from 2 places its just that this makes both have same ffmpeg
