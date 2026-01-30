From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix darwin build
Date: Fri, 30 Jan 2026 02:27:05 +0000
Message-ID: <485174.rc2744345431@nixpkgs.nixlore.dev>
In-Reply-To: <485174.patch.845d7f8f0f81@nixpkgs.nixlore.dev>
References: <485174@nixpkgs.nixlore.dev> <485174.patch.845d7f8f0f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485174#discussion_r2744345431
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/patches/swift-Frontend-Fix-a-small-unique_ptr-array-access.patch b/pkgs/development/compilers/swift/compiler/patches/swift-Frontend-Fix-a-small-unique_ptr-array-access.patch
> @@ -0,0 +1,35 @@
> [...]
> +is linked against a libc++ that has the `unique_ptr` hardening in
> +[this commit](https://github.com/llvm/llvm-project/commit/18df9d23ea390eaa50b41f3083a42f700a2b0e39)
> +enabled, it traps here.
> +
> +Instead, simply call `.get()` to retrieve the address of the
> +array, which works even when it is a zero-byte allocation.
> +
> +(cherry picked from commit bdf40184ab40eb59642cd825781d71d0711493eb)

Note that this shows the upstream commit that was backported.
