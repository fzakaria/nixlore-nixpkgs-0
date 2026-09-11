From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 11 Sep 2026 13:03:14 +0000
Message-ID: <544033.rc3989375655@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3986402583@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3986402583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3989375655
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

True. And it's not just [PCRE](https://github.com/JuliaLang/julia/blob/master/Make.inc#L41). It's also LLVM, BLAST, LAPACK, Zlib, cURL, and more. To be fair, the [build doc](https://github.com/JuliaLang/julia/blob/master/doc/src/devdocs/build/build.md#build-dependencies) warns that the Julia project only guarantees a successful build if you use the bundled packages. The needed fix is tedious. They seem to use a patched LLVM, and the patches are for v18, while our unstable is currently at 21. But it's still worth it, cause it is indeed an everything problem.
