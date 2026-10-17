From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 22:43:46 +0000
Message-ID: <574002.rc4304828000@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4303935421@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4303935421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304828000
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
> @@ -0,0 +1,235 @@
> [...]
> ++          const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;
> ++
> ++          // Treat `flagFile` as a response file for Clang. Because Clang expects response
> ++          // files to be expanded already at this point, it has to be expanded manually.
> ++          if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(llvm::StringRef(path))) {
> ++            const auto contents = (*buffer)->getMemBufferRef().getBuffer();
> ++            llvm::SmallVector<const char*> args;
> ++#if _WIN32

I did it initially when I was including Windows in the available platforms. We don’t support Nix natively there, but one could hypothetically cross-compile Swift to it. I can drop it since cross-compiling applications is the only thing that makes sense. I doubt a REPL or SwiftPM would really work natively with our setup.
