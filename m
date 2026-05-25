From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Mon, 25 May 2026 15:10:42 +0000
Message-ID: <514323.rc3298860132@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3257669481@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3257669481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3298860132
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper

I don't think so. This wrapper was already shared by non-clangd tools such as clang-format before this change, so this patch does not newly introduce the --query-driver handling for those executables. Also, clang-scan-deps does not support --query-driver, so this check should not affect it.
