From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 22:45:14 +0000
Message-ID: <574002.rc4304832263@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4303978595@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4303978595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304832263
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
> @@ -0,0 +1,235 @@
> [...]
> ++#else
> ++            llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
> ++#endif
> ++            auto& argVector = argIterator->second;
> ++            for (const auto& arg : args) {
> ++              argVector.push_back(std::string{arg});
> ++              if constexpr (std::is_same<T, const char *>::value) {
> ++                invocationArgStrs.push_back(argVector.back().c_str());

As discussed on Matrix, I split growing the vector with populating `invocationArgStrs`.
