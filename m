From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 18:46:46 +0000
Message-ID: <574002.rc4303996848@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4303996848
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
> @@ -0,0 +1,235 @@
> [...]
> ++            llvm::cl::TokenizeWindowsCommandLineNoCopy(contents, saver, args);
> ++#else
> ++            llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
> ++#endif
> ++            auto& argVector = argIterator->second;
> ++            for (const auto& arg : args) {
> ++              argVector.push_back(std::string{arg});
> ++              if constexpr (std::is_same<T, const char *>::value) {

(Opinion) This branching seems to be not very useful in this context. I'd just `invocationArgStrs.emplace_back(arg.c_str());`
