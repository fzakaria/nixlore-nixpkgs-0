From: "ArikRahman" <ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 18 Jul 2026 04:22:15 +0000
Message-ID: <543118.rc3607578743@nixpkgs.nixlore.dev>
In-Reply-To: <543118.rc3607574736@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.rc3607574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3607578743
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  libedit,
> +  libxml2,
> +  boost,
> +  glibcLocales,
> +}:
> +
> +let
> +  llvmPackages = llvmPackages_22;

Described here: [https://jank-lang.org/blog/2026-03-06-great-start/](https://jank-lang.org/blog/2026-03-06-great-start/)

"LLVM 22

On the tail of the garbage collection marathon, the eagerly awaited LLVM 22 release happened. We had been waiting for LLVM 22 to ship for several months, since it would be the first LLVM version which would have all of jank's required changes upstreamed. The goal was that this would allow us to stop vendoring our own Clang/LLVM with jank and instead rely on getting it from package managers. This would make jank easier to distribute and, crucially, make jank-compiled AOT programs easier to distribute. You can likely tell from my wording that this isn't how things went. LLVM 22 arrived with a couple of issues.

Firstly, some data which we use for very important things like loading object files, adding LLVM IR modules to the JIT runtime, interning symbols, etc was changed to be private. This can happen because the C++ API for Clang/LLVM is not considered a public API and thus is not given any stability guarantees. I have been in discussions with both Clang and LLVM devs to address these issues. They are aware of jank and want to support our use cases, but we will need to codify some of our expectations in upstreamed Clang/LLVM tests so that they are less likely to be broken in the future.

Secondly, upon upgrading to LLVM 22, I found two different performance regressions which basically rendered debug builds of jank unusable on Linux ([here](https://github.com/llvm/llvm-project/issues/179611) and [here](https://github.com/llvm/llvm-project/issues/182954)). Our startup time for jank debug builds went from 1 second to 1 minute and 16 seconds. The way jank works is quite unique. This is what allows us to achieve unprecedented C++ interop, but it also stresses Clang/LLVM in ways which are not always well supported. I have been working with the relevant devs to get these issues fixed, but the sad truth is that the fixes won't make it into LLVM 22. That means we'll need to wait several more months for LLVM 23 before we can rely on distro packages which don't have this issue."
