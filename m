From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 09:32:56 +0000
Message-ID: <563394.rc4024525415@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4024525415
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

> But it's worth noting that `#!/bin/sh` inside a nix sandbox is not bash, and it seems good discipline to document the shell dialect we are intending to use, so I would argue #!/usr/bin/env bash is preferable here?

I didn't see this reply yet when I wrote my previous one (I was looking into stdenv), but I don't see what the sandbox has to do with it at this level: `patchShebangs` will use whatever `stdenv` has put on the `(HOST_)PATH`, which is the bash package, in which `sh` == `bash`. Manually patching a script to change the shebang from one to the other beforehand is not done anywhere else in nixpkgs, is it?
