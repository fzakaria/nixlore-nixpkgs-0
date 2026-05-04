From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Mon, 04 May 2026 14:42:42 +0000
Message-ID: <514323.rc3182349955@nixpkgs.nixlore.dev>
In-Reply-To: <514323.r4220976648@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.r4220976648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3182349955
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh b/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh
> @@ -0,0 +1,46 @@
> +#!/bin/sh

```suggestion
#! @shell@
```

This script doesn't get its shebang rewritten like the one in `clang-tools` does. Inside a builder, `/bin/sh` is busybox, and the use of bash-specific features below means the script will fail badly. E.g. from `(( $# ))`:

```
/nix/store/ksi8irg270vd8264iscgdalc881pdcmp-clang-wrapper-21.1.8/bin/clang-scan-deps: line 5: 19: not found
/nix/store/ksi8irg270vd8264iscgdalc881pdcmp-clang-wrapper-21.1.8/bin/clang-scan-deps: line 23: 19: not found
```

You need to use a fixed store path like in `cc-wrapper.sh`.
