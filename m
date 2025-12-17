From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Wed, 17 Dec 2025 09:49:46 +0000
Message-ID: <470833.c3664552955@nixpkgs.nixlore.dev>
In-Reply-To: <470833@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#issuecomment-3664552955
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building the package works but launching it gives me a core dump
> 
> ```
> LIRC Socket Error :  QLocalSocket::ServerNotFoundError
> DisplayManager : unable to retrieve main display
> Unhandled FatalException: Failed to parse application engine script.
> Received signal 6
> #0 0x7fb874889595 base::debug::CollectStackTrace()
> #1 0x7fb87486e601 base::debug::StackTrace::StackTrace()
> #2 0x7fb874889c96 base::debug::(anonymous namespace)::StackDumpSignalHandler()
> #3 0x7fb86ae419c0 (/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6+0x419bf)
> #4 0x7fb86ae9caac __pthread_kill_implementation
> #5 0x7fb86ae4190e __GI_raise
> #6 0x7fb86ae28942 __GI_abort
> #7 0x562fa132c33e qtMessageOutput()
> #8 0x7fb86b72c0fb qt_message_print()
> #9 0x7fb86b72d58e qt_message()
> #10 0x7fb86b6d7d65 QMessageLogger::fatal()
> #11 0x562fa13221e6 main.cold
> #12 0x7fb86ae2a4d8 __libc_start_call_main
> #13 0x7fb86ae2a59b __libc_start_main_alias_2
> #14 0x562fa133eeb5 _start
>   r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
>  r12: 00007fb85dbb6380 r13: 00007ffdc6297450 r14: 0000000000000006 r15: 0000000000000000
>   di: 0000000000009a3d  si: 0000000000009a3d  bp: 00007ffdc6297300  bx: 0000000000009a3d
>   dx: 0000000000000006  ax: 0000000000000000  cx: 00007fb86ae9caac  sp: 00007ffdc62972c0
>   ip: 00007fb86ae9caac efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
>  trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
> [end of stack trace]
> Aborted                    (core dumped) ./result/bin/jellyfin-desktop
> ```

I'm having the same problem. However, it seems to be unrelated to this Pr. Maybe we should open a new issue for this, either here or upstream?
