From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Sat, 21 Mar 2026 23:44:32 +0000
Message-ID: <501797.c4104896752@nixpkgs.nixlore.dev>
In-Reply-To: <501797@nixpkgs.nixlore.dev>
References: <501797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501797#issuecomment-4104896752
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501797`
Commit: [`f816c186eb19797e39a3c84a82d8b54be290f354`](https://github.com/NixOS/nixpkgs/commit/f816c186eb19797e39a3c84a82d8b54be290f354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f816c186eb19797e39a3c84a82d8b54be290f354..pull/501797/head))
Merge: [`9afef56e3b865d2d62a58fc76213790770b0b201`](https://github.com/NixOS/nixpkgs/commit/9afef56e3b865d2d62a58fc76213790770b0b201)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23391304515

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- element-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.	Program arguments: /nix/store/yppcv1v8rdm3086ykynmf7w5yy61v30b-cctools-binutils-darwin-1010.6/bin/strip --enable-deterministic-archives -S /nix/store/dmw905hw2zgznwj3j9fqw106bamsk2pn-element-desktop-1.12.10/Applications/Element.app/Contents/Resources/build/icon.ico
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
/nix/store/yppcv1v8rdm3086ykynmf7w5yy61v30b-cctools-binutils-darwin-1010.6/bin/strip: error: &#x27;/nix/store/dmw905hw2zgznwj3j9fqw106bamsk2pn-element-desktop-1.12.10/Applications/Element.app/Contents/MacOS/Element&#x27;: The file was not recognized as a valid object file
0  libLLVM.dylib            0x000000010954f73c llvm::sys::PrintStackTrace(llvm::raw_ostream&amp;, int) + 72
1 /nix/store/yppcv1v8rdm3086ykynmf7w5yy61v30b-cctools-binutils-darwin-1010.6/bin/strip: error: &#x27;/nix/store/dmw905hw2zgznwj3j9fqw106bamsk2pn-element-desktop-1.12.10/bin/element-desktop&#x27;: The file was not recognized as a valid object file
 libLLVM.dylib            0x000000010954d220 llvm::sys::RunSignalHandlers() + 164
2  libLLVM.dylib            0x00000001095502f0 SignalHandler(int, __siginfo*, void*) + 312
3  libsystem_platform.dylib 0x000000019b1e56a4 _sigtramp + 56
4  libLLVM.dylib            0x000000010b20fdf8 std::__1::__wrap_iter&lt;llvm::objcopy::coff::Relocation*&gt; std::__1::vector&lt;llvm::objcopy::coff::Relocation, std::__1::allocator&lt;llvm::objcopy::coff::Relocation&gt;&gt;::__insert_with_size[abi:fn200100]&lt;llvm::object::coff_relocation const*, llvm::object::coff_relocation const*&gt;(std::__1::__wrap_iter&lt;llvm::objcopy::coff::Relocation const*&gt;, llvm::object::coff_relocation const*, llvm::object::coff_relocation const*, long) + 200
5  libLLVM.dylib            0x000000010b20e968 llvm::objcopy::coff::COFFReader::readSections(llvm::objcopy::coff::Object&amp;) const + 468
6  libLLVM.dylib            0x000000010b20fa14 llvm::objcopy::coff::COFFReader::create() const + 236
7  libLLVM.dylib            0x000000010b20924c llvm::objcopy::coff::executeObjcopyOnBinary(llvm::objcopy::CommonConfig const&amp;, llvm::objcopy::COFFConfig const&amp;, llvm::object::COFFObjectFile&amp;, llvm::raw_ostream&amp;) + 80
8  libLLVM.dylib            0x000000010b207e94 llvm::objcopy::executeObjcopyOnBinary(llvm::objcopy::MultiFormatConfig const&amp;, llvm::object::Binary&amp;, llvm::raw_ostream&amp;) + 208
9  libLLVM.dylib            0x00000001095307fc llvm::writeToOutput(llvm::StringRef, std::__1::function&lt;llvm::Error (llvm::raw_ostream&amp;)&gt;) + 684
10 llvm-objcopy             0x00000001003011d4 llvm_objcopy_main(int, char**, llvm::ToolContext const&amp;) + 2520
11 llvm-objcopy             0x0000000100302274 main + 88
12 dyld                     0x000000019ae0ab98 start + 6076
xargs: strip: terminated by signal 11</pre>
