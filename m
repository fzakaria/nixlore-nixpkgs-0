From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Wed, 11 Feb 2026 01:39:50 +0000
Message-ID: <485380.rc2791064478@nixpkgs.nixlore.dev>
In-Reply-To: <485380.rc2785415537@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev> <485380.rc2785415537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#discussion_r2791064478
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh

It can break some C code that happens to use headers that conflict with C++ standard library stuff. I was trying to use the following patch, but I got blocked by the other issues and didn’t dig further.

```diff
diff --git a/pkgs/development/compilers/swift/compiler/patches/swift-linux-fix-libc-paths.patch b/pkgs/development/compilers/swift/compiler/patches/swift-linux-fix-libc-paths.patch
index a2e84a193d..331d463b55 100644
--- a/pkgs/development/compilers/swift/compiler/patches/swift-linux-fix-libc-paths.patch
+++ b/pkgs/development/compilers/swift/compiler/patches/swift-linux-fix-libc-paths.patch
@@ -24,7 +24,7 @@
 +  // Nix adds the C++ stdlib include path using `-isystem`.
 +  llvm::append_range(includeDirs,
 +                     DriverArgs.getAllArgValues(
-+                         clang::driver::options::OPT_isystem));
++                         clang::driver::options::OPT_cxx_isystem));
  
    for (const auto &includeDir : includeDirs) {
      Path dir(includeDir);
```
