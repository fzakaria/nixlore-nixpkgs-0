From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix RiscV cross-compilation
Date: Sun, 12 Oct 2025 23:19:07 +0000
Message-ID: <450961.c3395458560@nixpkgs.nixlore.dev>
In-Reply-To: <450961@nixpkgs.nixlore.dev>
References: <450961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450961#issuecomment-3395458560
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first failure I got ***before*** this PR is:
```
FAILED: [code=1] JavaScriptCore/DerivedSources/LLIntAssembly.h /build/webkitgtk-2.50.0/build/JavaScriptCore/DerivedSources/LLIntAssembly.h 
cd /build/webkitgtk-2.50.0/build/JavaScriptCore/DerivedSources && /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E env CMAKE_CXX_COMPILER_ID=Clang GCC_OFFLINEASM_SOURCE_MAP=OFF >
/build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/ast.rb:1004:in `lowerDefault': Unhandled opcode transferp at WebAssembly.asm:720 (due to WebAssembly.asm:720) (LoweringError)
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/riscv64.rb:1691:in `lowerRISCV64'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:126:in `lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:188:in `block in lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:186:in `each'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:186:in `lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:399:in `block (5 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:101:in `inAsm'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:398:in `block (4 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/settings.rb:201:in `emitCodeInConfiguration'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:396:in `block (3 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/settings.rb:107:in `forSettings'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:381:in `block (2 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:377:in `each'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:377:in `block in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:361:in `open'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:361:in `<main>'
/build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/ast.rb:1004:in `lowerDefault': Unhandled opcode transferp at WebAssembly.asm:720 (RuntimeError)
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/riscv64.rb:1691:in `lowerRISCV64'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:126:in `lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:188:in `block in lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:186:in `each'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/backends.rb:186:in `lower'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:399:in `block (5 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:101:in `inAsm'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:398:in `block (4 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/settings.rb:201:in `emitCodeInConfiguration'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:396:in `block (3 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/settings.rb:107:in `forSettings'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:381:in `block (2 levels) in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:377:in `each'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:377:in `block in <main>'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:361:in `open'
        from /build/webkitgtk-2.50.0/Source/JavaScriptCore/offlineasm/asm.rb:361:in `<main>'
```
But I can confirm `pkgsCross.riscv64.webkitgtk_x_x` builds with this PR.

https://github.com/user-attachments/assets/7857616e-35c8-4d09-b98a-6ef5bd44befe
