From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: set CXX for consistency
Date: Mon, 02 Feb 2026 15:44:54 +0000
Message-ID: <486298.rc2754994172@nixpkgs.nixlore.dev>
In-Reply-To: <486298.rc2754985934@nixpkgs.nixlore.dev>
References: <486298@nixpkgs.nixlore.dev> <486298.rc2754985934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486298#discussion_r2754994172
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
> @@ -6,9 +6,17 @@
> [...]
> +  # Avoid potential hard-to-debug linking issues by setting the C++
> +  # compiler as well. It is not used by the Linux kernel, but can be
> +  # used by modules. This avoids linking object files built with
> +  # wrapped and unwrapped compilers.
> +  #
> +  # Besides clang, all C++ compilers we have, seem to offer g++, so we
> +  # can simplify the check here.
> +  "CXX=${lib.getExe' stdenv.cc.cc (if stdenv.cc.isClang then "clang++" else "g++")}"

Maybe we could refactor this so compilers have a passthru attribute?  Otherwise we're duplicating this information in conditionals between here and cc-wrapper.
