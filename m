From: "thomas725" <thomas725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: karere: need to manually set GST_PLUGIN_PATH_1_0 environment variable to make it not crash all the time and enable audio
Date: Mon, 13 Jul 2026 12:05:14 +0000
Message-ID: <539711.c4957742067@nixpkgs.nixlore.dev>
In-Reply-To: <539711@nixpkgs.nixlore.dev>
References: <539711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539711#issuecomment-4957742067
X-GitHub-Login: thomas725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched my Karere package from 26.05 to unstable but still see frequent crashes without my manual environment variable workaround:
```
           PID: 490663 (WebKitWebProces)
           UID: 1000 (user)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2026-07-13 14:00:58 CEST (51s ago)
  Command Line: /nix/store/3qkzaa5j02mc4m7a35x12li36f4ixfmb-webkitgtk-2.52.3+abi=6.0/libexec/webkitgtk-6.0/WebKitWebProcess 5 77
    Executable: /nix/store/3qkzaa5j02mc4m7a35x12li36f4ixfmb-webkitgtk-2.52.3+abi=6.0/libexec/webkitgtk-6.0/WebKitWebProcess
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-io.github.tobagin.karere@4ad21586dda04ed79e1431801e8ce713.service
          Unit: user@1000.service
     User Unit: app-io.github.tobagin.karere@4ad21586dda04ed79e1431801e8ce713.service
         Slice: user-1000.slice
     Owner UID: 1000 (user)
       Boot ID: 28270e316f0b4474bfe189efd28be788
    Machine ID: 766f88fe93ca4452b11d0fa1d2ce3389
      Hostname: LenovoP16vnixos
       Storage: /var/lib/systemd/coredump/core.WebKitWebProces.1000.28270e316f0b4474bfe189efd28be788.490663.1783944058000000.zst (present)
  Size on Disk: 209.4M
       Message: Process 490663 (WebKitWebProces) of user 1000 dumped core.
...
                Stack trace of thread 2:
                #0  0x000074106329fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x000074106324265e raise (libc.so.6 + 0x4265e)
                #2  0x0000741063229350 abort (libc.so.6 + 0x29350)
                #3  0x000074106a4f4ebb _Z16WTFCrashWithInfoiPKcS0_i (libwebkitgtk-6.0.so.4 + 0x6f4ebb)
                #4  0x000074106d3caf5b _ZN7WebCore27MediaPlayerPrivateGStreamer15createAudioSinkEv (libwebkitgtk-6.0.so.4 + 0x35caf5b)
                #5  0x000074106d3ca2e4 _ZN7WebCore27MediaPlayerPrivateGStreamerC1ERNS_11MediaPlayerE (libwebkitgtk-6.0.so.4 + 0x35ca2e4)
                #6  0x000074106d3e8228 _ZNK7WebCore27MediaPlayerFactoryGStreamer23createMediaEnginePlayerERNS_11MediaPlayerE (libwebkitgtk-6.0.so.4 + 0x35e8228)
                #7  0x000074106d310c82 _ZN7WebCore11MediaPlayer23loadWithNextMediaEngineEPKNS_18MediaPlayerFactoryE (libwebkitgtk-6.0.so.4 + 0x3510c82)
                #8  0x000074106d310a32 _ZN7WebCore11MediaPlayer4loadERKN3WTF3URLERKNS_22MediaPlayerLoadOptionsE (libwebkitgtk-6.0.so.4 + 0x3510a32)
                #9  0x000074106caec3f1 _ZN7WebCore16HTMLMediaElement12loadResourceERKN3WTF3URLERKNS_11ContentTypeE (libwebkitgtk-6.0.so.4 + 0x2cec3f1)
                #10 0x000074106cb20861 _ZN3WTF6Detail15CallableWrapperIZN7WebCore15ActiveDOMObject38queueCancellableTaskKeepingObjectAliveINS2_16HTMLMediaElementEZNS5_19selectMediaResourceEvE3$_0EEvRT_NS2_10TaskSourceERNS_21TaskCancellationGroupEOT0_EUlvE_vJEE4callEv (libwebkitgtk-6.0.so.4 + 0x2d20861)
                #11 0x000074106c86f174 _ZN7WebCore9EventLoop3runESt8optionalIN3WTF15ApproximateTimeEE (libwebkitgtk-6.0.so.4 + 0x2a6f174)
                #12 0x000074106c932eab _ZN7WebCore15WindowEventLoop17didReachTimeToRunEv (libwebkitgtk-6.0.so.4 + 0x2b32eab)
                #13 0x000074106c934334 _ZN3WTF6Detail15CallableWrapperIZN7WebCore5TimerC1INS2_15WindowEventLoopES5_Qaaaasr3WTF24HasRefPtrMemberFunctionsIT_EE5valuentsr3WTF29HasThreadSafeWeakPtrFunctionsIS6_EE5valuesr3WTF19HasWeakPtrFunctionsIS6_EE5valueEERS6_MT0_FvvEEUlvE_vJEE4callEv (libwebkitgtk-6.0.so.4 + 0x2b34334)
                #14 0x000074106d1adbd0 _ZN7WebCore12ThreadTimers24sharedTimerFiredInternalEv (libwebkitgtk-6.0.so.4 + 0x33adbd0)
                #15 0x000074106812d0fe _ZZN3WTF7RunLoop9TimerBaseC1EONS_3RefIS0_NS_12RawPtrTraitsIS0_EENS_21DefaultRefDerefTraitsIS0_EEEENS_12ASCIILiteralEEN3$_08__invokeEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b2d0fe)
                #16 0x000074106812b5d9 _ZN3WTF7RunLoop3$_38__invokeEP8_GSourcePFiPvES4_ (libjavascriptcoregtk-6.0.so.1 + 0x1b2b5d9)
                #17 0x0000741068700c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #18 0x0000741068704a31 g_main_context_dispatch (libglib-2.0.so.0 + 0x66a31)
                #19 0x000074106812bc69 _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b2bc69)
                #20 0x000074106812bfea _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b2bfea)
                #21 0x000074106b1c54c0 _ZN6WebKit14WebProcessMainEiPPc (libwebkitgtk-6.0.so.4 + 0x13c54c0)
                #22 0x000074106322b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #23 0x000074106322b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #24 0x00005b437078a075 _start (WebKitWebProcess + 0x1075)
...
```
