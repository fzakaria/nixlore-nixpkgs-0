From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Tue, 27 Jan 2026 03:43:55 +0000
Message-ID: <483584.c3802916666@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3802916666
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue:
```
error: Cannot build '/nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4xhl8sgydl4xmj9v1h4qknh011vbs5xr-swift-5.10.1-doc
         /nix/store/c97ysqzz9w49422qiq7jgbzk2zq38vg7-swift-5.10.1-man
         /nix/store/cz7q9k1h4mc94dnihm7dj5668zfjxk34-swift-5.10.1-lib
         /nix/store/h8jlj4jnxb2jisj0a895fr8171qgysws-swift-5.10.1
         /nix/store/jg5pi99pq36m55i8yvdhvhrgy7zmnccd-swift-5.10.1-dev
       Last 25 log lines:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/AST/TBDGenRequests.h:24:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/IRGen/Linking.h:23:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILInstruction.h:1149:17: warning: 'offsetof' on non-standard-layout type 'SingleValueInstruction' [-Winvalid-offsetof]
       >  1149 |   static_assert(offsetof(SingleValueInstruction, kind) ==
       >       |                 ^                                ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/tools/lldb-moduleimport-test/lldb-moduleimport-test.cpp:22:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/Frontend/Frontend.h:43:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/Subsystems.h:20:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/AST/TBDGenRequests.h:24:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/IRGen/Linking.h:23:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-58708-2218198967/src/swift/include/swift/SIL/SILInstruction.h:1150:17: warning: 'offsetof' on non-standard-layout type 'NonSingleValueInstruction' [-Winvalid-offsetof]
       >  1150 |                 offsetof(NonSingleValueInstruction, kind),
       >       |                 ^                                   ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > 7 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv
error: Cannot build '/nix/store/h15ql53h1ryrfc1n28kfhh9f4kjbfnpn-mpv-0.41.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/18zdlb19fdn2a0fc3pd5hsmd6iv7y1bw-mpv-0.41.0-dev
         /nix/store/9g267d7xhq88z482j2v8f7h21xgskygc-mpv-0.41.0
         /nix/store/hl54gkh8naqnrj8lvf8nld7xxjny96jv-mpv-0.41.0-man
         /nix/store/jxiq8ii3j56yvcfz166c7ddjjmnjg58g-mpv-0.41.0-doc
error: Cannot build '/nix/store/90gi7sjbxghqcbzjwp4if8rnwkp7h959-swift-wrapper-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4vjp1fc62brcf9nrsl921x361ngxm9n5-swift-wrapper-5.10.1-man
         /nix/store/7nszilqipi279da6cbm7ap10x42wrhph-swift-wrapper-5.10.1
```
