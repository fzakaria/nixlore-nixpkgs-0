From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 18:29:10 +0000
Message-ID: <574002.rc4303935421@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4303935421
X-GitHub-Login: booxter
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

(Question) Why do we need to handle win32?
