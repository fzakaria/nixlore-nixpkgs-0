From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpnote: 1.25.12 -> 1.25.13
Date: Sun, 27 Jul 2025 22:41:52 +0000
Message-ID: <427982.c3124769176@nixpkgs.nixlore.dev>
In-Reply-To: <427982@nixpkgs.nixlore.dev>
References: <427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427982#issuecomment-3124769176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does actually fail to build on darwin:
```
warning: mac-notification-sys@0.6.6: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
warning: mac-notification-sys@0.6.6: Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: mac-notification-sys@0.6.6: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/Cocoa-20DYEGRKN97NG.pcm': 'No such file or directory'
warning: mac-notification-sys@0.6.6: In file included from objc/notify.m:1:
warning: mac-notification-sys@0.6.6: objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
warning: mac-notification-sys@0.6.6:     1 | #import <Cocoa/Cocoa.h>
warning: mac-notification-sys@0.6.6:       |  ~~~~~~~^
warning: mac-notification-sys@0.6.6: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/CoreServices-1JNICY4GX6X0V.pcm': 'No such file or directory'
warning: mac-notification-sys@0.6.6: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/Foundation-217YO9PP5G04N.pcm': 'No such file or directory'
warning: mac-notification-sys@0.6.6: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/ObjectiveC-2TN2CSVJ05S33.pcm': 'No such file or directory'
warning: mac-notification-sys@0.6.6: 5 errors generated.
error: failed to run custom build command for `mac-notification-sys v0.6.6`
```
Also, there is a merge conflict.
