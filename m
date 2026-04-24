From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Fri, 24 Apr 2026 11:53:48 +0000
Message-ID: <511014.c4312926861@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4312926861
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is really strange because iaito returns the version correctly:
> 
> ```
> [azahi@eonwe:~/src/nixpkgs]$ /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/iaito -v
> iaito 6.1.4
> QThreadStorage: entry 8 destroyed before end of thread 0x55d4eb138830
> QThreadStorage: entry 7 destroyed before end of thread 0x55d4eb138830
> QThreadStorage: entry 3 destroyed before end of thread 0x55d4eb138830
> QThreadStorage: entry 2 destroyed before end of thread 0x55d4eb138830
> 
> [azahi@eonwe:~/src/nixpkgs]$ echo $?
> 0
> ```


```
patching script interpreter paths in /nix/store/yi7i026ll565vzpjm542gcjxkp04mi6d-iaito-6.1.4
stripping (with command strip and flags -S -p) in  /nix/store/yi7i026ll565vzpjm542gcjxkp04mi6d-iaito-6.1.4/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 6.1.4 in the output of the command /nix/store/yi7i026ll565vzpjm542gcjxkp04mi6d-iaito-6.1.4/bin/iaito -v

build for iaito-6.1.4 failed in installCheckPhase with exit code 2
To attach, run the following command:
    sudo /nix/store/ksr4kryl9jl2rmgyhjw9bn2divr3s2d5-attach/bin/attach 7329435

~ sudo /nix/store/ksr4kryl9jl2rmgyhjw9bn2divr3s2d5-attach/bin/attach 7329435

bash-5.3$ /nix/store/yi7i026ll565vzpjm542gcjxkp04mi6d-iaito-6.1.4/bin/iaito  -v
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-brcm, wayland-egl, wayland, eglfs, linuxfb, minimalegl, minimal, vkkhrdisplay, xcb, offscreen, vnc.

Aborted                    (core dumped) /nix/store/yi7i026ll565vzpjm542gcjxkp04mi6d-iaito-6.1.4/bin/iaito -v
```

isse seems to be that the executable requires GUI, even when run only with `-v`
