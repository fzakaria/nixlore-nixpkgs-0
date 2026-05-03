From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 14:19:28 +0000
Message-ID: <516017.c4366377263@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4366377263
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh 

Interesting how `nethack-x11` seems to fail when exiting as well, but only under XWayland:
```
Warning: Cannot convert string "-*-fixed-medium-*-*-*-15-*-*-*-*-*-*-*" to type FontStruct

Signal received.
  Generating more information you may report:

[00] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(NH_panictrace_libc+0x47) [0x56b77aa13d47]
[01] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(NH_abort+0x8c) [0x56b77a8fe92c]
[02] /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7e628ca42790]
[03] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(+0x3303b9) [0x56b77aafb3b9]
[04] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtCallCallbacks+0x160) [0x7e628ceebc10]
[05] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtConfigureWidget+0x212) [0x7e628cefee32]
[06] /nix/store/r4980j0fwjmk84kcm04kmgxidic1mq6n-libxaw-1.0.16/lib/libXaw.so.7(+0x5ce8d) [0x7e628cfd5e8d]
[07] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtConfigureWidget+0x212) [0x7e628cefee32]
[08] /nix/store/r4980j0fwjmk84kcm04kmgxidic1mq6n-libxaw-1.0.16/lib/libXaw.so.7(+0x34585) [0x7e628cfad585]
[09] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtConfigureWidget+0x212) [0x7e628cefee32]
[10] /nix/store/r4980j0fwjmk84kcm04kmgxidic1mq6n-libxaw-1.0.16/lib/libXaw.so.7(XawVendorShellExtResize+0x7d) [0x7e628cfd474d]
[11] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtDispatchEventToWidget+0x6ca) [0x7e628cefb30a]
[12] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(+0x2591c) [0x7e628cefb91c]
[13] /nix/store/vqisl3q8b600dhrpj2a12bk4r5vzn3g4-libxt-1.3.1/lib/libXt.so.6(XtDispatchEvent+0x159) [0x7e628cefbab9]
[14] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(x_event+0x21b) [0x56b77aaf771b]
[15] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(display_text_window+0x2ea) [0x56b77ab056aa]
[16] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(really_done+0x1122) [0x56b77a8fce62]
[17] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(done+0xcf) [0x56b77a8fd68f]
[18] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(done2+0x5f) [0x56b77a8fe9af]
[19] /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/lib/nethackdir/nethack(doextcmd+0x26) [0x56b77a891f16]
results/nethack-x11-x86_64-linux/bin/nethack-x11: line 25: 106149 Aborted                    (core dumped) /nix/store/00yz4ag0y9ry8h76hffxahz6im75al8a-nethack-x11-5.0.0/games/nethack "$@"
nethack exited abnormally, attempting to recover save file...
Cannot open level 0 for ?lock.0.
```

It looks like 3.6.7 also failed on exit in a similar manner, again, only under XWayland: 
```
Warning: Cannot convert string "-*-fixed-medium-*-*-*-15-*-*-*-*-*-*-*" to type FontStruct
/nix/store/qqigi46qwi7dx4na4xybp2pwlna6sgpr-nethack-x11-3.6.7/bin/nethack-x11: line 25: 106579 Segmentation fault         (core dumped) /nix/store/qqigi46qwi7dx4na4xybp2pwlna6sgpr-nethack-x11-3.6.7/games/nethack "$@"
nethack exited abnormally, attempting to recover save file...
Cannot open level 0 for ?lock.0.
```
