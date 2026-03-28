From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sat, 28 Mar 2026 17:28:28 +0000
Message-ID: <500850.r4025798008@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#pullrequestreview-4025798008
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should be adjusted to include the right attribute name.

I‘m still not able to build:
```
transmission> Running phase: buildPhase
transmission> build flags: -j10 SHELL=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash
transmission> [  0%] Building C object third-party/wildmat/CMakeFiles/wildmat.dir/wildmat.c.o
transmission> [  0%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/converters.cc.o
transmission> [  0%] Building CXX object tests/gtest/CMakeFiles/gtestall.dir/__/__/third-party/googletest/googletest/src/gtest_main.cc.o
transmission> [  0%] Building C object third-party/madler-crcany/CMakeFiles/MadlerCrcany.dir/crc32iscsi.c.o
transmission> [  0%] Building CXX object macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o
transmission> [  1%] Building CXX object tests/gtest/CMakeFiles/gtestall.dir/__/__/third-party/googletest/googletest/src/gtest-all.cc.o
transmission> [  2%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/app.cc.o
transmission> error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2OO6LJ0PHHCQ1/Foundation-3RVXCON1IKJGS.pcm': 'No such file or directory'
transmission> In file included from /nix/var/nix/b/5wyhgvb6g8jm6f8hp0xbqifh08/source/macosx/VDKQueue/VDKQueue.mm:22:
transmission> /nix/var/nix/b/5wyhgvb6g8jm6f8hp0xbqifh08/source/macosx/VDKQueue/VDKQueue.h:93:9: fatal error: could not build module 'Foundation'
transmission>    93 | #import <Foundation/Foundation.h>
transmission>       |  ~~~~~~~^
transmission> error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2OO6LJ0PHHCQ1/Darwin-2TNE4UKCUMBN2.pcm': 'No such file or directory'
transmission> 3 errors generated.
transmission> make[2]: *** [macosx/VDKQueue/CMakeFiles/vdkqueue.dir/build.make:79: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o] Error 1
transmission> make[1]: *** [CMakeFiles/Makefile2:837: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/all] Error 2
transmission> make[1]: *** Waiting for unfinished jobs....
```
Perhaps we need to disable the relevant cache, or direct it elsewhere. But I’m confused as to why it presumably builds fine on your machine – perhaps something to do with the sandbox, but `/homeless-shelter` shouldn’t exist even when it’s turned off.
