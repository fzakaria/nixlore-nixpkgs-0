From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {crystal_1_14,crystal_1_15,crystal_1_16,crystal_1_17}: bump LLVM; crystal_1_11: drop
Date: Fri, 05 Sep 2025 12:59:41 +0000
Message-ID: <439928.r3189269927@nixpkgs.nixlore.dev>
In-Reply-To: <439928@nixpkgs.nixlore.dev>
References: <439928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439928#pullrequestreview-3189269927
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though there are several failures on GitHub Actions. 👍

NOTE:
`mint` package seems unstable.
For example, nixpkgs-review for revision 32b36d9477f4b9064becab9c50f255658a2eb5c3 failed on x86_64-linux, and the latest result for 48c2a4e44078ae665aec1eddc0b1f4e562c0e7d1 only passed on that x86_64-linux.
Additionally, I couldn't get a full set of results on the `ubuntu-24.04-arm` GitHub Actions runner, likely due to a lack of resources.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439928`
Commit: `48c2a4e44078ae665aec1eddc0b1f4e562c0e7d1`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mint

  :white_check_mark: 27 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-darwin`

mint
<pre>[0x10a418896] *GC::realloc&lt;Pointer(UInt8), Int32&gt;:Pointer(UInt8) +38 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a4141ee] *String::Builder#resize_to_capacity&lt;Int32&gt;:Pointer(UInt8) +30 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a4143c0] *String::Builder#to_s:String +128 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a40386e] *String::interpolation&lt;Colorize::Object(String), Colorize::Object(String)&gt;:String +1150 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10ad1c79d] *Mint::TerminalSnippet@Mint::TerminalSnippet::render&lt;String, String, Int64, Int64, Int32, Int32&gt;:String +7869 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10ad1a8d0] *Mint::TerminalSnippet@Mint::TerminalSnippet::render:filename:input:from:to:width&lt;String, String, Int64, Int64, Int32&gt;:String +64 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10ad1a619] *Mint::Render::Terminal#snippet&lt;Mint::Error::SnippetData&gt;:Nil +89 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a50b4cd] *Mint::Error#to_terminal:IO+ +477 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a39b165] ~procProc(Nil)@spec/errors_spec.cr:8 +261 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a5c0ff6] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +246 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a5c0edf] *Spec::Example#run:Nil +1839 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a55d2ec] *Spec::RootContext@Spec::Context#internal_run:Nil +124 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a55d26a] *Spec::RootContext#run:Nil +26 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a52ffe4] *Spec::CLI#execute_examples:Nil +52 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a34e52b] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/ci82c9xx3cm54kggnd7qdn7vy8b36s87-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +91 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a4fefbc] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +492 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a4a4761] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +33 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a4a46c6] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +102 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x10a2fd84b] main +27 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-3546-4236015163/source/.crystal/crystal-run-spec.tmp
[0x7ff80e1bd418] start +1896 in /usr/lib/dyld</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mint

  :white_check_mark: 27 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-darwin`

mint
<pre>[0x104197908] *Exception::CallStack::print_backtrace:Nil +112 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041113a0] ~procProc(Int32, Pointer(LibC::SiginfoT), Pointer(Void), Nil)@/nix/store/jrq978gm4r57ypd8mcz47x3d11km1h7c-crystal-1.16.3-lib/crystal/crystal/system/unix/signal.cr:173 +276 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x19c910624] _sigtramp +56 in /usr/lib/system/libsystem_platform.dylib
[0x1041e5e10] *GC::malloc_atomic&lt;UInt64&gt;:Pointer(Void) +84 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp (2 times)
[0x1041e5db4] *GC::malloc_atomic&lt;UInt32&gt;:Pointer(Void) +16 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041e050c] *String::Builder#initialize&lt;Int32&gt;:Bool +188 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041e0440] *String::Builder::new&lt;Int32&gt;:String::Builder +96 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041c9170] *String#gsub&lt;Regex, String&gt;:String +1756 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041ca680] *String#uncolorize:String +44 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x104173ed0] ~procProc(Nil)@spec/errors_spec.cr:8 +380 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x10437e358] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +228 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x10437e248] *Spec::Example#run:Nil +1932 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x104319d8c] *Spec::RootContext@Spec::Context#internal_run:Nil +152 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x104319ce8] *Spec::RootContext#run:Nil +28 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1042edc00] *Spec::CLI#execute_examples:Nil +48 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1041142a4] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/jrq978gm4r57ypd8mcz47x3d11km1h7c-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +108 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1042bdf60] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +476 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x104267a14] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +40 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x104267960] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +112 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp
[0x1040adf20] main +32 in /nix/var/nix/builds/nix-build-mint-0.24.1.drv-2676-2506379928/source/.crystal/crystal-run-spec.tmp</pre>

Reviewed-by: kachick <kachick@users.noreply.github.com>
