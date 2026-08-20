From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Thu, 20 Aug 2026 00:08:16 +0000
Message-ID: <552872.c5349524494@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#issuecomment-5349524494
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552872 --package pkgsLLVM.zig`
Commit: `041d21900195c0672ebab5ba9b58f72a50c598eb`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkgsLLVM.zig

---

pkgsLLVM.zig
<pre>&gt;&gt;&gt; referenced by zig_llvm-ar.cpp
&gt;&gt;&gt;               zig_llvm-ar.cpp.o:(addChildMember(std::__1::vector&lt;llvm::NewArchiveMember, std::__1::allocator&lt;llvm::NewArchiveMember&gt;&gt;&amp;, llvm::object::Archive::Child const&amp;, bool)) in archive zigcpp/libzigcpp.a
&gt;&gt;&gt; referenced by InputFiles.cpp.o:(lld::coff::getArchiveMembers(lld::coff::COFFLinkerContext&amp;, llvm::object::Archive*)) in archive /nix/store/jzmzg686aicbk39x2q50akfxnaz9fshl-lld-aarch64-unknown-linux-gnu-21.1.8-lib/lib/liblldCOFF.a
&gt;&gt;&gt; referenced 3 more times

aarch64-unknown-linux-gnu-ld: error: undefined symbol: llvm::Triple::Triple(std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt;&amp;&amp;)
&gt;&gt;&gt; referenced by zig_llvm.cpp
&gt;&gt;&gt;               zig_llvm.cpp.o:(llvm::Triple::Triple(char const*)) in archive zigcpp/libzigcpp.a
&gt;&gt;&gt; referenced by zig_llvm.cpp
&gt;&gt;&gt;               zig_llvm.cpp.o:(llvm::Triple::Triple(char const*)) in archive zigcpp/libzigcpp.a
&gt;&gt;&gt; referenced by CodeGenAction.cpp.o:(clang::CodeGenAction::loadModule(llvm::MemoryBufferRef)) in archive /nix/store/fjp2hsij07ssv2r3ra7wl9xj3p532vma-clang-aarch64-unknown-linux-gnu-21.1.8-lib/lib/libclangCodeGen.a
&gt;&gt;&gt; referenced 37 more times

aarch64-unknown-linux-gnu-ld: error: undefined symbol: llvm::format_provider&lt;std::__1::chrono::time_point&lt;std::__1::chrono::system_clock, std::__1::chrono::duration&lt;long long, std::__1::ratio&lt;1l, 1000000000l&gt;&gt;&gt;, void&gt;::format(std::__1::chrono::time_point&lt;std::__1::chrono::system_clock, std::__1::chrono::duration&lt;long long, std::__1::ratio&lt;1l, 1000000000l&gt;&gt;&gt; const&amp;, llvm::raw_ostream&amp;, llvm::StringRef)
&gt;&gt;&gt; referenced by zig_llvm-ar.cpp
&gt;&gt;&gt;               zig_llvm-ar.cpp.o:(llvm::support::detail::provider_format_adapter&lt;std::__1::chrono::time_point&lt;std::__1::chrono::system_clock, std::__1::chrono::duration&lt;long long, std::__1::ratio&lt;1l, 1000000000l&gt;&gt;&gt;&amp;&gt;::format(llvm::raw_ostream&amp;, llvm::StringRef)) in archive zigcpp/libzigcpp.a

aarch64-unknown-linux-gnu-ld: error: too many errors emitted, stopping now (use --error-limit=0 to see all errors)
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
