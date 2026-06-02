From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Tue, 02 Jun 2026 14:43:37 +0000
Message-ID: <519073.c4603556632@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4603556632
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround is to set `QTWEBENGINE_FORCE_USE_GBM=0` - but yea it's broken

This causes a segfault for me:

```sh
$ QTWEBENGINE_FORCE_USE_GBM=0 jellyfin-desktop
LIRC Socket Error :  QLocalSocket::ServerNotFoundError
libCEC ERROR: could not open a connection (try 1)
vo/libmpv: No render context set.
cplayer: Error opening/initializing the VO window.
Cannot load libcuda.so.1
Received signal 11 SEGV_MAPERR 000000000008
#0 0x77d4a3995da5 base::debug::CollectStackTrace()
#1 0x77d4a3981e98 base::debug::StackTrace::StackTrace()
#2 0x77d4a399624a base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x77d499842790 (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6+0x4278f)
#4 0x77d451ec6f98 iris_resource_from_memobj
#5 0x77d450884d1d st_texture_storage
#6 0x77d45086f884 _mesa_texture_storage_memory
#7 0x77d450b4f9cf texstorage_memory
#8 0x77d450b50a1b _mesa_TexStorageMem2DEXT
#9 0x77d49e1a84ef QtWebEngineCore::NativeSkiaOutputDeviceOpenGL::texture()
#10 0x77d49e204402 QtWebEngineCore::RenderWidgetHostViewQtDelegateItem::updatePaintNode()
#11 0x77d49c308aac QQuickWindowPrivate::updateDirtyNode()
#12 0x77d49c3092ec QQuickWindowPrivate::updateDirtyNodes()
#13 0x77d49c30db28 QQuickWindowPrivate::syncSceneGraph()
#14 0x77d49c57126f QSGRenderThread::sync()
#15 0x77d49c57290a QSGRenderThread::syncAndRender()
#16 0x77d49c5738c3 QSGRenderThread::run()
#17 0x77d49a3b9188 QThreadPrivate::start()
#18 0x77d49989dd53 start_thread
#19 0x77d49992563c __clone3
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000000 r11: 0000000000000000
 r12: 0000000000000000 r13: 0000574cbbaf9380 r14: 0000000000000000 r15: 000077d355043ea0
  di: 0000000000000000  si: 000077d3550134b0  bp: 000077d3aaffc610  bx: 000077d3aaffc670
  dx: 0000000000000000  ax: 000077d3550134b0  cx: 0000000000000000  sp: 000077d3aaffc5e0
  ip: 000077d451ec6f98 efl: 0000000000010202 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000008
[end of stack trace]
[1]    39548 segmentation fault (core dumped)  QTWEBENGINE_FORCE_USE_GBM=0 jellyfin-desktop
```
