From: "pyrotek45" <pyrotek45@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 9.0 -> 9.2
Date: Wed, 25 Feb 2026 15:29:21 +0000
Message-ID: <494059.c3960095840@nixpkgs.nixlore.dev>
In-Reply-To: <494059@nixpkgs.nixlore.dev>
References: <494059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494059#issuecomment-3960095840
X-GitHub-Login: pyrotek45
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to add pkgs.libGL to the buildInputs or paths array? some Lv2 plugs expect it, most noticeably The usual suspects JP8080 emulation (JE8086).  I looked everywhere for a solution and figured out that i could use a wrapper to fix the issue. then i found this and figured i would let you guys know of it as well. perhaps this isnt the spot but im not sure where to let anyone know. this is the wrapper im currently using. 

```
  ardour8-wrapped = pkgs.symlinkJoin {
    name = "ardour8-wrapped";
    paths = [ pkgs.ardour pkgs.libGL ]
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/ardour8 \
        --prefix LD_LIBRARY_PATH : "${pkgs.libGL}/lib" \
    '';
  };
```

I suspect the issue will remain in the 9.2 version unless  its added to the paths or buildinputs (im not 100% sure how the building works here ) or paths. without the libGL, the plug will not load and give an error. also, to anyone looking for a fix to run JE8086 emulator in  ardour on  nixos, this is how you do it. 

im not exactly sure if what im asking for is the correct fix,  but im hoping someone else can help me figure this issue out. or let me know where i can post this to help me get a solid fix. all i can figure is that ardour needs access tot he libGL.so, otherwise i get this error. 

```
lilv_lib_open(): error: Failed to open library /home/pyrotek45/.lv2/JE8086.lv2/libJE8086.so (libGL.so.1: cannot open shared object file: No such file or directory)
```

Im just hoping to help someone else who might run into the same issue.
