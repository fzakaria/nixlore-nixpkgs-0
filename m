From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p4v, qt6.qtwebengine: fatal `Error loading V8 startup snapshot file` or SIGTRAP in `ui::ResourceBundle::GetLocalizedStringImpl` when launching P4V
Date: Tue, 17 Nov 2026 23:29:35 +0000
Message-ID: <589682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589682
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After a routine `nixos-rebuild --upgrade boot` last week, I noticed that [P4V](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/applications/version-management/p4v/default.nix) crashed on launch (see log below). P4V is a Qt program, so I started looking at QtWebEngine and related packages. After a few days' work, I managed to bisect down to [nixos-26.05.14234.f1e5c356f35d](https://releases.nixos.org/?prefix=nixos/26.05/nixos-26.05.14234.f1e5c356f35d/) as the last good release, with [nixos-26.05.14561.b349185bb79c](https://releases.nixos.org/?prefix=nixos/26.05/nixos-26.05.14561.b349185bb79c/) as the first known bad release.

I stopped my bisecting there, as to go further, I'd have to start compiling all of Qt myself. Instead, I used GitHub to [compare between the two releases](https://github.com/NixOS/nixpkgs/compare/f1e5c356f35d07e7b71a6b5e6c9338e0b029e0c0...b349185bb79c7cf7ad8ea8c097931730bf473c71), and noticed #579302, which has changes to QtWebEngine, and all of the changes there were relevant to the crashes I was seeing. Something about how P4V is built and packaged has problems with this.

If you try out [P4V on nixpkgs-unstable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/p4/p4v/package.nix), you'll get a slightly more helpful error when using GDB on P4V (also see logs below, needs a special method to use GDB). The log is different because the newer version no longer prints the stack trace to the terminal. This is also the reason I suspect #579302, because running this newer version fails on `ui::ResourceBundle::GetLocalizedStringImpl`, which is in the localization stack.

### Steps to reproduce

Optional: apply this patch to NixPkgs get a more recent version of P4V which gives a better error message in GDB or Plasma crash handler (Dr. Konqui)
```patch
diff --git a/pkgs/by-name/p4/p4v/package.nix b/pkgs/by-name/p4/p4v/package.nix
index 1e0deb5f9b0b..82779b5c279a 100644
--- a/pkgs/by-name/p4/p4v/package.nix
+++ b/pkgs/by-name/p4/p4v/package.nix
@@ -10,8 +10,8 @@ let
   # Upstream replaces minor versions, so use archived URLs.
   srcs = {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20260414052921/https://filehost.perforce.com/perforce/r26.1/bin.linux26x86_64/p4v.tgz";
-      sha256 = "sha256-89Xz9dxAeLGOOr90K0CdlxjrfIf9vUmyZV3tzWspWdQ=";
+      url = "https://ftp.perforce.com/perforce/r26.3/bin.linux26x86_64/p4v.tgz";
+      sha256 = "sha256-zzKrKl4D4YLX8AAR/BXv4PGF+j12yALtnJl1PvZl5rU=";
     };
     aarch64-darwin = fetchurl {
       url = "https://web.archive.org/web/20260414052748/https://filehost.perforce.com/perforce/r26.1/bin.macosx12u/P4V.dmg";
@@ -27,7 +27,7 @@ let
 in
 mkDerivation {
   pname = "p4v";
-  version = "2026.1/2933292";
+  version = "2026.3/3115448";
 
   src =
     srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
1. Set your nix-channel to nixos-26.05.14561.b349185bb79c or later and build your system
2. Install P4V (`pkgs.p4v`, need to allow un-free software) to your user account using your NixOS configuration method of choice
3. Launch P4V via terminal `p4v` or from your desktop environment
4. P4V should crash

### Minimal reproducer
```nix
# None, sorry, I don't use flakes :(
```
### Expected behaviour

When running P4V, either from a terminal or from your desktop environment, you should be greeted by a login window.

### Screenshots

_No response_

### Relevant log output
```console
> p4v # nixpkgs-26.05, version 2024.2
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
[1117/151158.773621:FATAL:../../../src/3rdparty/chromium/gin/v8_initializer.cc:679] Error loading V8 startup snapshot file
#0 0x7ed4fdc32a45 base::debug::CollectStackTrace()
#1 0x7ed4fdc1eb98 base::debug::StackTrace::StackTrace()
#2 0x7ed4fdb1141e logging::LogMessage::Flush()
#3 0x7ed4f827a70d logging::LogMessageFatal::~LogMessageFatal()
#4 0x7ed4ff903620 gin::V8Initializer::LoadV8SnapshotFromFile()
#5 0x7ed4ff9037ab gin::V8Initializer::LoadV8Snapshot()
#6 0x7ed4fd19eb8b content::ContentMainRunnerImpl::Initialize()
#7 0x7ed4fd19ba0d content::RunContentProcess()
#8 0x7ed4fd19bddf content::ContentMain()
#9 0x7ed4f83e779a QtWebEngineCore::processMain()
#10 0x611e3f27039a main
#11 0x7ed4f442b285 __libc_start_call_main
#12 0x7ed4f442b338 __libc_start_main_alias_2
#13 0x611e3f270515 _start

[1117/151158.773620:FATAL:../../../src/3rdparty/chromium/gin/v8_initializer.cc:679] Error loading V8 startup snapshot file
#0 0x769db4c32a45 base::debug::CollectStackTrace()
#1 0x769db4c1eb98 base::debug::StackTrace::StackTrace()
#2 0x769db4b1141e logging::LogMessage::Flush()
#3 0x769daf27a70d logging::LogMessageFatal::~LogMessageFatal()
#4 0x769db6903620 gin::V8Initializer::LoadV8SnapshotFromFile()
#5 0x769db69037ab gin::V8Initializer::LoadV8Snapshot()
#6 0x769db419eb8b content::ContentMainRunnerImpl::Initialize()
#7 0x769db419ba0d content::RunContentProcess()
#8 0x769db419bddf content::ContentMain()
#9 0x769daf3e779a QtWebEngineCore::processMain()
#10 0x5d607cfe139a main
#11 0x769dab42b285 __libc_start_call_main
#12 0x769dab42b338 __libc_start_main_alias_2
#13 0x5d607cfe1515 _start

[5636:5636:1117/151159.448504:FATAL:ntent/browser/zygote_host/zygote_host_impl_linux.cc:210] Check failed: ReceiveFixedMessage(fds[0], kZygoteBootMessage, sizeof(kZygoteBootMessage), &boot_pid). : No such file or directory (2)
#0 0x709db0232a45 base::debug::CollectStackTrace()
#1 0x709db021eb98 base::debug::StackTrace::StackTrace()
#2 0x709db011141e logging::LogMessage::Flush()
#3 0x709db011267b logging::LogMessage::~LogMessage()
#4 0x709db0112733 logging::ErrnoLogMessage::~ErrnoLogMessage()
#5 0x709db0115290 logging::NotReachedNoreturnError::~NotReachedNoreturnError()
#6 0x709daee6793e content::ZygoteHostImpl::LaunchZygote()
#7 0x709daf79c42a content::(anonymous namespace)::LaunchZygoteHelper()
#8 0x709dae03f59e content::ZygoteCommunication::Init()
#9 0x709dadfc59d2 content::CreateGenericZygote()
#10 0x709daf79ecc6 content::ContentMainRunnerImpl::Initialize()
#11 0x709daaa7439b QtWebEngineCore::WebEngineContext::WebEngineContext()
#12 0x709daaa7582e QtWebEngineCore::WebEngineContext::current()
#13 0x709daa9ea04d QtWebEngineCore::ProfileAdapter::globalQObjectRoot()
#14 0x709db01027ca QWebEngineProfile::defaultProfile()
#15 0x0000006b513d mainP4v()
#16 0x00000062ea32 main
#17 0x709da682b285 __libc_start_call_main
#18 0x709da682b338 __libc_start_main_alias_2
#19 0x0000006b4e5e _start

Received signal 6
#0 0x709db0232a45 base::debug::CollectStackTrace()
#1 0x709db021eb98 base::debug::StackTrace::StackTrace()
#2 0x709db0232eea base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x709da68421a0 (/nix/store/pagq7gjgxqbi09g0091x2cxwq2kwxyx8-glibc-2.42-103/lib/libc.so.6+0x4219f)
#4 0x709da689eecc __pthread_kill_implementation
#5 0x709da684206e __GI_raise
#6 0x709da6829350 __GI_abort
#7 0x709daa87a5d4 logging::LogMessage::HandleFatal()
#8 0x709db0111616 logging::LogMessage::Flush()
#9 0x709db011267b logging::LogMessage::~LogMessage()
#10 0x709db0112733 logging::ErrnoLogMessage::~ErrnoLogMessage()
#11 0x709db0115290 logging::NotReachedNoreturnError::~NotReachedNoreturnError()
#12 0x709daee6793e content::ZygoteHostImpl::LaunchZygote()
#13 0x709daf79c42a content::(anonymous namespace)::LaunchZygoteHelper()
#14 0x709dae03f59e content::ZygoteCommunication::Init()
#15 0x709dadfc59d2 content::CreateGenericZygote()
#16 0x709daf79ecc6 content::ContentMainRunnerImpl::Initialize()
#17 0x709daaa7439b QtWebEngineCore::WebEngineContext::WebEngineContext()
#18 0x709daaa7582e QtWebEngineCore::WebEngineContext::current()
#19 0x709daa9ea04d QtWebEngineCore::ProfileAdapter::globalQObjectRoot()
#20 0x709db01027ca QWebEngineProfile::defaultProfile()
#21 0x0000006b513d mainP4v()
#22 0x00000062ea32 main
#23 0x709da682b285 __libc_start_call_main
#24 0x709da682b338 __libc_start_main_alias_2
#25 0x0000006b4e5e _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000000 r11: 0000000000000246
 r12: 00000000000000e2 r13: 00007ffdf0db7930 r14: 0000000000000006 r15: 0000000000000518
  di: 0000000000001604  si: 0000000000001604  bp: 00007ffdf0db62b0  bx: 0000000000001604
  dx: 0000000000000006  ax: 0000000000000000  cx: 0000709da689eecc  sp: 00007ffdf0db6270
  ip: 0000709da689eecc efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]

------------------

> P4VHOST="gdb" p4v # nixpkgs-unstable, version 2026.3
# lots of GDB spam...
Thread 1 "p4v.bin" received signal SIGTRAP, Trace/breakpoint trap.
0x00007ffff196ded7 in ui::ResourceBundle::GetLocalizedStringImpl[abi:cxx11](int) const () from /nix/store/l4sdibf4caskyvdchm9rzph0xakrjp9a-qtwebengine-6.140.0-rc/lib/libQt6WebEngineCore.so.6

------------------

# See also, the drkonqui core dump
```
### Additional context

I'm sorry I can't provide more info than this; I've reached my knowledge limits with Qt, GDB, C++, and Nix with tracking all this down.

Dr. Konqui crash dump
```
           PID: 34516 (p4v.bin)
           UID: 1000 (willem)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Tue 2026-11-17 16:25:46 MST (7s ago)
  Command Line: /nix/store/4m4cfd8068kwa6hm47qm5ixxmk8mgrap-p4v-unwrapped-2026.3-3115448/bin/p4v.bin
    Executable: /nix/store/4m4cfd8068kwa6hm47qm5ixxmk8mgrap-p4v-unwrapped-2026.3-3115448/bin/p4v.bin
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.yakuake-2955.scope/tab(34423).scope
          Unit: user@1000.service
     User Unit: app-org.kde.yakuake-2955.scope
         Slice: user-1000.slice
     Owner UID: 1000 (willem)
       Boot ID: be32f5fa0fc1445b8edad5468058b526
    Machine ID: c1a78e9944f14c9b91ab12ed5d264ca7
      Hostname: rh-desktop-willem-linux
       Storage: /var/lib/systemd/coredump/core.p4v\x2ebin.1000.be32f5fa0fc1445b8edad5468058b526.34516.1794957946000000.zst (present)
  Size on Disk: 7.1M
       Message: Process 34516 (p4v.bin) of user 1000 dumped core.
                
                Module libdisplay-info.so.3 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-xkb.so.1 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb-cursor.so.0 without build-id.
                Module libxkbcommon-x11.so.0 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libduktape.so.207 without build-id.
                Module libcjson.so.1 without build-id.
                Module libmbedcrypto.so.16 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libdvdcss.so.2 without build-id.
                Module libnuma.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libXrender.so.1 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libvdpau.so.1 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module librist.so.4 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libgmp.so.10 without build-id.
                Module libbluray.so.3 without build-id.
                Module libopenmpt.so.0 without build-id.
                Module libdvdread.so.8 without build-id.
                Module libdvdnav.so.4 without build-id.
                Module libbz2.so.1 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.216 without build-id.
                Module libx264.so.165 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libtheoradec.so.2 without build-id.
                Module libtheoraenc.so.2 without build-id.
                Module libSvtAv1Enc.so.4 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module liboapv.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libaom.so.3 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module liblzma.so.5 without build-id.
                Module libvpx.so.12 without build-id.
                Module libswresample.so.7 without build-id.
                Module libdrm.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.78 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libvulkan.so without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libxkbfile.so.1 without build-id.
                Module libtiff.so.6 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libminizip.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libasound.so.2 without build-id.
                Module libxcb.so.1 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebp.so.7 without build-id.
                Module libpng16.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libavutil.so.61 without build-id.
                Module libavformat.so.63 without build-id.
                Module libavcodec.so.63 without build-id.
                Module libopus.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libsnappy.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libpulse.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libQt6WebEngineWidgets.so.6 without build-id.
                Stack trace of thread 34516:
                #0  0x00007dbdacf6ded7 _ZNK2ui14ResourceBundle22GetLocalizedStringImplB5cxx11Ei (libQt6WebEngineCore.so.6 + 0x756ded7)
                #1  0x00007dbdacf6e071 _ZN2ui14ResourceBundle18GetLocalizedStringB5cxx11Ei (libQt6WebEngineCore.so.6 + 0x756e071)
                #2  0x00007dbdacf70090 _ZN9l10n_util14GetStringUTF16B5cxx11Ei (libQt6WebEngineCore.so.6 + 0x7570090)
                #3  0x00007dbdab50331c _ZN18pdf_extension_util10AddStringsENS_16PdfViewerContextEPN4base9DictValueE (libQt6WebEngineCore.so.6 + 0x5b0331c)
                #4  0x00007dbda66f4ff1 _ZN10extensions35ComponentExtensionResourceManagerQtC1Ev (libQt6WebEngineCore.so.6 + 0xcf4ff1)
                #5  0x00007dbda674f71c _ZN10extensions25ExtensionsBrowserClientQt4InitEv (libQt6WebEngineCore.so.6 + 0xd4f71c)
                #6  0x00007dbda66e5552 _ZN15QtWebEngineCore18BrowserMainPartsQt21PreMainMessageLoopRunEv (libQt6WebEngineCore.so.6 + 0xce5552)
                #7  0x00007dbda9b35813 _ZN7content15BrowserMainLoop21PreMainMessageLoopRunEv (libQt6WebEngineCore.so.6 + 0x4135813)
                #8  0x00007dbdaa5b85b2 _ZN7content17StartupTaskRunner14RunAllTasksNowEv (libQt6WebEngineCore.so.6 + 0x4bb85b2)
                #9  0x00007dbda9b35dab _ZN7content15BrowserMainLoop18CreateStartupTasksEv (libQt6WebEngineCore.so.6 + 0x4135dab)
                #10 0x00007dbda9b395ba _ZN7content21BrowserMainRunnerImpl10InitializeENS_18MainFunctionParamsE (libQt6WebEngineCore.so.6 + 0x41395ba)
                #11 0x00007dbda6848dbc _ZN15QtWebEngineCore16WebEngineContextC1Ev (libQt6WebEngineCore.so.6 + 0xe48dbc)
                #12 0x00007dbda6849bee _ZN15QtWebEngineCore16WebEngineContext7currentEv (libQt6WebEngineCore.so.6 + 0xe49bee)
                #13 0x00007dbda67b473d _ZN15QtWebEngineCore14ProfileAdapter17globalQObjectRootEv (libQt6WebEngineCore.so.6 + 0xdb473d)
                #14 0x00007dbdaba5acee _ZN17QWebEngineProfile14defaultProfileEv (libQt6WebEngineCore.so.6 + 0x605acee)
                #15 0x00000000006fa602 _Z7mainP4viPPc (p4v.bin + 0x2fb602)
                #16 0x000000000065d3f2 main (p4v.bin + 0x25e3f2)
                #17 0x00007dbda162b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #18 0x00007dbda162b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #19 0x00000000006e17ae _start (p4v.bin + 0x2e27ae)
                
                Stack trace of thread 34553:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34555:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb4503d _ZN4base8internal12WorkerThread15RunSharedWorkerEv (libQt6WebEngineCore.so.6 + 0x614503d)
                #8  0x00007dbdabb45258 _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x6145258)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34525:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda171b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007dbda0c2cff6 _xcb_conn_wait (libxcb.so.1 + 0xdff6)
                #3  0x00007dbda0c2f24a xcb_wait_for_event (libxcb.so.1 + 0x1024a)
                #4  0x00007dbd96e9fa88 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x68a88)
                #5  0x00007dbda21ddd40 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3ddd40)
                #6  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34551:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda170f45b wait4 (libc.so.6 + 0x10f45b)
                #2  0x00007dbdabb89b58 _ZNK4base7Process26WaitForExitWithTimeoutImplEiPiNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6189b58)
                #3  0x00007dbdabb89f31 _ZN4base12_GLOBAL__N_116BackgroundReaper10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x6189f31)
                #4  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #5  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34558:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabaa56b5 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x60a56b5)
                #7  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #8  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #9  0x00007dbdabb4d19d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d19d)
                #10 0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #11 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34562:
                #0  0x00007dbdb36bf05e _dl_lookup_symbol_x (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xc05e)
                #1  0x00007dbdb36c3d03 _dl_relocate_object_no_relro (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x10d03)
                #2  0x00007dbdb36c6bb1 _dl_relocate_object (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x13bb1)
                #3  0x00007dbdb36c1a37 dl_open_worker_begin (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xea37)
                #4  0x00007dbdb36b5489 _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #5  0x00007dbdb36c0c0a dl_open_worker (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xdc0a)
                #6  0x00007dbdb36b5489 _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #7  0x00007dbdb36c10ea _dl_open (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xe0ea)
                #8  0x00007dbda169b6d4 dlopen_doit (libc.so.6 + 0x9b6d4)
                #9  0x00007dbdb36b5489 _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #10 0x00007dbdb36b55e9 _dl_catch_error (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25e9)
                #11 0x00007dbda169b123 _dlerror_run (libc.so.6 + 0x9b123)
                #12 0x00007dbda169b79b dlopen@GLIBC_2.2.5 (libc.so.6 + 0x9b79b)
                #13 0x00007dbd9df22f5d loader_scanned_icd_add (libvulkan.so + 0x40f5d)
                #14 0x00007dbd9df2774a loader_icd_scan.constprop.0 (libvulkan.so + 0x4574a)
                #15 0x00007dbd9df2951c terminator_EnumerateInstanceExtensionProperties (libvulkan.so + 0x4751c)
                #16 0x00007dbd9df35d94 vkEnumerateInstanceExtensionProperties (libvulkan.so + 0x53d94)
                #17 0x00007dbdad2eefcf _ZNK5angle13VulkanLibrary25GetInstanceExtensionNamesB5cxx11Ev (libQt6WebEngineCore.so.6 + 0x78eefcf)
                #18 0x00007dbdad2efb01 _ZN5angle13VulkanLibrary17getVulkanInstanceEv (libQt6WebEngineCore.so.6 + 0x78efb01)
                #19 0x00007dbdad2efd35 _ZN5angle26GetSystemInfoVulkanWithICDEPNS_10SystemInfoENS_2vk3ICDE (libQt6WebEngineCore.so.6 + 0x78efd35)
                #20 0x00007dbdac44c9f9 _ZN8features20IsDefaultANGLEVulkanEv (libQt6WebEngineCore.so.6 + 0x6a4c9f9)
                #21 0x00007dbdad33be9e _ZN2gl4init12_GLOBAL__N_1L18GetEGLInitDisplaysEbbbbbbbPKN4base11CommandLineEPSt6vectorINS_11DisplayTypeESaIS7_EE (libQt6WebEngineCore.so.6 + 0x793be9e)
                #22 0x00007dbdad33d1bd _ZN2gl4init30GetDisplayInitializationParamsEPbPSt6vectorINS_11DisplayTypeESaIS3_EE (libQt6WebEngineCore.so.6 + 0x793d1bd)
                #23 0x00007dbdad33d43c _ZN2gl4init26InitializeGLOneOffPlatformENS_13GpuPreferenceE (libQt6WebEngineCore.so.6 + 0x793d43c)
                #24 0x00007dbdad33d5fb _ZN2gl4init40InitializeGLOneOffPlatformImplementationEbbNS_13GpuPreferenceE (libQt6WebEngineCore.so.6 + 0x793d5fb)
                #25 0x00007dbdad33d72b _ZN2gl4init12_GLOBAL__N_1L32InitializeGLOneOffPlatformHelperEbNS_13GpuPreferenceE (libQt6WebEngineCore.so.6 + 0x793d72b)
                #26 0x00007dbdad342b80 _ZN2gl4init30InitializeGLNoExtensionsOneOffEbNS_13GpuPreferenceE (libQt6WebEngineCore.so.6 + 0x7942b80)
                #27 0x00007dbdaddb1246 _ZN3gpu7GpuInit19InitializeInProcessEPN4base11CommandLineERKNS_14GpuPreferencesE (libQt6WebEngineCore.so.6 + 0x83b1246)
                #28 0x00007dbdadfccc85 _ZN7content18InProcessGpuThread4InitEv (libQt6WebEngineCore.so.6 + 0x85ccc85)
                #29 0x00007dbdabb4d355 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d355)
                #30 0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #31 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #32 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34556:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda172bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007dbdabb9b947 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x619b947)
                #3  0x00007dbdabb9bc60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x619bc60)
                #4  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #5  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #6  0x00007dbdabb4ccc4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x614ccc4)
                #7  0x00007dbda9b3cc3e _ZN7content22BrowserProcessIOThread11IOThreadRunEPN4base7RunLoopE (libQt6WebEngineCore.so.6 + 0x413cc3e)
                #8  0x00007dbdabb4d348 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d348)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34560:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34552:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda172bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007dbdabb9b947 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x619b947)
                #3  0x00007dbdabb9bc60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x619bc60)
                #4  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #5  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #6  0x00007dbdabb4ccc4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x614ccc4)
                #7  0x00007dbdabb3f02d _ZN4base8internal13ServiceThread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x613f02d)
                #8  0x00007dbdabb4d348 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d348)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34524:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda171c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x00007dbda10fc0d6 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a0d6)
                #3  0x00007dbda10fc91f g_main_context_iteration (libglib-2.0.so.0 + 0x6a91f)
                #4  0x00007dbda236375d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x56375d)
                #5  0x00007dbda1fded6b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1ded6b)
                #6  0x00007dbda211cce3 _ZN7QThread4execEv (libQt6Core.so.6 + 0x31cce3)
                #7  0x00007dbda3b57fd4 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x47fd4)
                #8  0x00007dbda21ddd40 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3ddd40)
                #9  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34554:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda172bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007dbdabb9b947 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x619b947)
                #3  0x00007dbdabb9bc60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x619bc60)
                #4  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #5  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #6  0x00007dbdabb4d19d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d19d)
                #7  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #8  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #9  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34564:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34565:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda172bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007dbdabb9b947 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x619b947)
                #3  0x00007dbdabb9bc60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x619bc60)
                #4  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #5  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #6  0x00007dbdabb4ccc4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x614ccc4)
                #7  0x00007dbdadebab5c _ZN7content12_GLOBAL__N_113ChildIOThread3RunEPN4base7RunLoopE (libQt6WebEngineCore.so.6 + 0x84bab5c)
                #8  0x00007dbdabb4d348 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d348)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34561:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda171b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007dbdabb70ae4 _ZN4base12_GLOBAL__N_127InotifyReaderThreadDelegate10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x6170ae4)
                #3  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #4  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34559:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34557:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34567:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabaa56b5 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x60a56b5)
                #7  0x00007dbdabb2cf96 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x612cf96)
                #8  0x00007dbdabae38e9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x60e38e9)
                #9  0x00007dbdabb4d19d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x614d19d)
                #10 0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #11 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34566:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdad1bebac _ZN2cc27SingleThreadTaskGraphRunner3RunEv (libQt6WebEngineCore.so.6 + 0x77bebac)
                #5  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #6  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34563:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda169bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007dbda169ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007dbdabb6a52a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x616a52a)
                #4  0x00007dbdabb98221 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6198221)
                #5  0x00007dbdabb04e8f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6104e8f)
                #6  0x00007dbdabb44721 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x6144721)
                #7  0x00007dbdabb44fdd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x6144fdd)
                #8  0x00007dbdabb451cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61451cb)
                #9  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #10 0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 34545:
                #0  0x00007dbda16a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007dbda171b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007dbdaa774f36 _ZN7content17SandboxIPCHandler3RunEv (libQt6WebEngineCore.so.6 + 0x4d74f36)
                #3  0x00007dbdabb6ad19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x616ad19)
                #4  0x00007dbda169f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x00007dbda172ba4c __clone3 (libc.so.6 + 0x12ba4c)
                ELF object binary architecture: AMD x86-64

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.05 (Yarara), 26.05.14630.f68407657ad2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/15vbkvcpddlaibg5jh7aj1a3apfnmp9x-nixos-26.05/nixos`

Other info:
- Desktop environment: KDE Plasma version 6.6.6
- KDE Frameworks version: 6.26.0
- Qt version: 6.11.3
- Kernel version: 7.3.4
- Graphics Platform: Wayland

### Notify maintainers

@K900 - author of #579302
@impl @nathyong @nioncode - maintainers of P4V

I'd love to help out with maintaining P4V, as I'm using it on NixOS for work, but as this issue shows, my knowledge levels aren't quite there yet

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589682
