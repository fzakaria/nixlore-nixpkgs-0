From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Mon, 08 Jun 2026 15:45:35 +0000
Message-ID: <523828.c4650737720@nixpkgs.nixlore.dev>
In-Reply-To: <523828@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#issuecomment-4650737720
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have noticed that playing audio messages requires gstreamer and its plugins to be added. Otherwise the process crashes on playback:

```
#0  0x00007a293549fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
#1  0x00007a293544265e raise (libc.so.6 + 0x4265e)
#2  0x00007a2935429350 abort (libc.so.6 + 0x29350)
#3  0x00007a293c8f4ebb _Z16WTFCrashWithInfoiPKcS0_i (libwebkitgtk-6.0.so.4 + 0x6f4ebb)
#4  0x00007a293f7caf5b _ZN7WebCore27MediaPlayerPrivateGStreamer15createAudioSinkEv (libwebkitgtk-6.0.so.4 + 0x35caf5b)
#5  0x00007a293f7ca2e4 _ZN7WebCore27MediaPlayerPrivateGStreamerC1ERNS_11MediaPlayerE (libwebkitgtk-6.0.so.4 + 0x35ca2e4)
#6  0x00007a293f7e8228 _ZNK7WebCore27MediaPlayerFactoryGStreamer23createMediaEnginePlayerERNS_11MediaPlayerE (libwebkitgtk-6.0.so.4 + 0x35e8228)
#7  0x00007a293f710c82 _ZN7WebCore11MediaPlayer23loadWithNextMediaEngineEPKNS_18MediaPlayerFactoryE (libwebkitgtk-6.0.so.4 + 0x3510c82)
#8  0x00007a293f710a32 _ZN7WebCore11MediaPlayer4loadERKN3WTF3URLERKNS_22MediaPlayerLoadOptionsE (libwebkitgtk-6.0.so.4 + 0x3510a32)
#9  0x00007a293eeec3f1 _ZN7WebCore16HTMLMediaElement12loadResourceERKN3WTF3URLERKNS_11ContentTypeE (libwebkitgtk-6.0.so.4 + 0x2cec3f1)
#10 0x00007a293ef20861 _ZN3WTF6Detail15CallableWrapperIZN7WebCore15ActiveDOMObject38queueCancellableTaskKeepingObjectAliveINS2_16HTMLMediaElementEZNS5_19selectMediaResourceEvE3$_0EEvRT_NS2_10TaskSourceERNS_21TaskCancellationGroupEOT0_EUlvE_vJEE4callEv (libwebkitgtk-6.0.so.4 + 0x2d20861)
#11 0x00007a293ec6f174 _ZN7WebCore9EventLoop3runESt8optionalIN3WTF15ApproximateTimeEE (libwebkitgtk-6.0.so.4 + 0x2a6f174)
#12 0x00007a293ed32eab _ZN7WebCore15WindowEventLoop17didReachTimeToRunEv (libwebkitgtk-6.0.so.4 + 0x2b32eab)
#13 0x00007a293ed34334 _ZN3WTF6Detail15CallableWrapperIZN7WebCore5TimerC1INS2_15WindowEventLoopES5_Qaaaasr3WTF24HasRefPtrMemberFunctionsIT_EE5valuentsr3WTF29HasThreadSafeWeakPtrFunctionsIS6_EE5valuesr3WTF19HasWeakPtrFunctionsIS6_EE5valueEERS6_MT0_FvvEEUlvE_vJEE4callEv (libwebkitgtk-6.0.so.4 + 0x2b34334)
#14 0x00007a293f5adbd0 _ZN7WebCore12ThreadTimers24sharedTimerFiredInternalEv (libwebkitgtk-6.0.so.4 + 0x33adbd0)
#15 0x00007a293a32d0fe _ZZN3WTF7RunLoop9TimerBaseC1EONS_3RefIS0_NS_12RawPtrTraitsIS0_EENS_21DefaultRefDerefTraitsIS0_EEEENS_12ASCIILiteralEEN3$_08__invokeEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b2d0fe)
#16 0x00007a293a32b5d9 _ZN3WTF7RunLoop3$_38__invokeEP8_GSourcePFiPvES4_ (libjavascriptcoregtk-6.0.so.1 + 0x1b2b5d9)
#17 0x00007a293a9ecc4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
#18 0x00007a293a9f0a31 g_main_context_dispatch (libglib-2.0.so.0 + 0x66a31)
#19 0x00007a293a32bc69 _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b2bc69)
#20 0x00007a293a32bfea _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b2bfea)
#21 0x00007a293d5c54c0 _ZN6WebKit14WebProcessMainEiPPc (libwebkitgtk-6.0.so.4 + 0x13c54c0)
#22 0x00007a293542b285 __libc_start_call_main (libc.so.6 + 0x2b285)
#23 0x00007a293542b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
#24 0x000063fec5979075 _start (/nix/store/3qkzaa5j02mc4m7a35x12li36f4ixfmb-webkitgtk-2.52.3+abi=6.0/libexec/webkitgtk-6.0/WebKitWebProcess + 0x1075)
```

I verified this is the case by adding these packages to `buildInputs`, where `wrapGAppsHook4` will pick them up and add them to `GST_PLUGIN_SYSTEM_PATH` automatically iirc. This fixed it for me:

```
buildInputs = old.buildInputs ++ (with final.gst_all_1; [
  gstreamer
  gst-plugins-base
  gst-plugins-good
  gst-plugins-bad
]);
```
