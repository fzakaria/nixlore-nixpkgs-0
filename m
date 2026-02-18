From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: add darwin support
Date: Wed, 18 Feb 2026 07:30:33 +0000
Message-ID: <491588.c3919174395@nixpkgs.nixlore.dev>
In-Reply-To: <491588@nixpkgs.nixlore.dev>
References: <491588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491588#issuecomment-3919174395
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws I have the same problem building the x86_64-darwin version. For me it seems to fail because `env` complains about a broken interpreter. This might be a rosetta problem, so I'm not sure to count this against this PR. Do you have the same issue?

Extract from the build log:

```log
[134/2773] CC obj/third_party/nasm/nasm/insnsd.o
[135/2773] CC obj/third_party/nasm/nasm/insnsa.o
[136/2773] LINK ./nasm
FAILED: [code=126] nasm 
TOOL_VERSION=1771355546 ../../build/toolchain/apple/linker_driver.py -Wcrl,driver,../../../../../../../store/fv50h2fzmapcpq7qx0rhidg4q6pwi1bf-signal-webrtc-llvm-cc-and-bintools/bin/clang++ -Wcrl,strippath,../../../../../../../store/fv50h2fzmapcpq7qx0rhidg4q6pwi1bf-signal-webrtc-llvm-cc-and-bintools/bin/llvm-strip -Wcrl,installnametoolpath,../../../../../../../store/fv50h2fzmapcpq7qx0rhidg4q6pwi1bf-signal-webrtc-llvm-cc-and-bintools/bin/llvm-install-name-tool  -fuse-ld=lld -Wl,-fatal_warnings -Wl,--icf=all -Wl,--color-diagnostics -Wl,--strict-auto-link -Wl,--no-call-graph-profile-sort --target=x86_64-apple-darwin -Wl,-fixup_chains -no-canonical-prefixes -Wl,-dead_strip -isysroot ../../../../../../../store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacos-version-min=12.0 -Wl,-ObjC -Wl,--no-warn-duplicate-rpath -Wl,-no_warn_duplicate_libraries -o "./nasm" "@./nasm.rsp" 
sh: ../../build/toolchain/apple/linker_driver.py: /usr/bin/env: bad interpreter: Operation not permitted
[137/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jccolor.o
[138/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jcmainct.o
[139/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jclossls.o
[140/2773] CXX obj/rtc_base/net_helpers/net_helpers.o
[141/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jcprepct.o
[142/2773] CXX obj/api/units/data_rate/data_rate.o
[143/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jdapistd.o
[144/2773] CC obj/third_party/libjpeg_turbo/libjpeg12/jcsample.o
[145/2773] CXX obj/api/video/video_rtp_headers/video_content_type.o
[146/2773] CXX obj/api/video/video_rtp_headers/color_space.o
[147/2773] CXX obj/api/rtp_headers/rtp_headers.o
[148/2773] CXX obj/api/video/video_rtp_headers/video_timing.o
[149/2773] CXX obj/rtc_base/logging/logging.o
ninja: build stopped: subcommand failed.
```
