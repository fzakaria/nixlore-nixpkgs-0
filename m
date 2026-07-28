From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Tue, 28 Jul 2026 06:52:05 +0000
Message-ID: <521960.c5100918919@nixpkgs.nixlore.dev>
In-Reply-To: <521960@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#issuecomment-5100918919
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues:
1. This may be fpc-specific, but I cannot make it run with a sandbox. I'm not sure what it actually fails on, but the console log contains this which seems most relevant:
```
error	16:43:12.369415+1000	kernel	Sandbox: ppca64(23814) deny(1) file-read-metadata /Applications/Xcode.app/Contents/Developer/usr/bin/ld
error	16:43:12.389575+1000	kernel	Sandbox: bash(23821) deny(1) process-exec* /Applications/Xcode.app/Contents/Developer/usr/bin/ld
error	16:43:12.389595+1000	kernel	Sandbox: bash(23821) deny(1) file-read-metadata /Applications/Xcode.app/Contents/Developer/usr/bin/ld
```
Does ultrastardx try to force the xcode's ld explicitly somehow? Or is that the compiler?

2. Skipping the sandbox temporarily, the build still fails to link:
```
...
Linking ../game/ultrastardx
ld: warning: passed two min versions (10.8, 14.0) for platform macOS. Using 14.0.
ld: framework not found Cocoa
An error occurred while linking
Error: Error while linking
Fatal: There were 1 errors compiling module, stopping
Fatal: Compilation aborted
Error: /nix/store/0lcz7yjlmp8g65j5a39gj0jnl7rfq8bq-fpc-3.2.2/bin/ppca64 returned an error exitcode
make[1]: *** [Makefile:259: ../game/ultrastardx] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-24435-2313494337/source/src'
make: *** [Makefile:135: all] Error 2
```
