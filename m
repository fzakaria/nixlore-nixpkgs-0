From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:11:23 +0000
Message-ID: <506150.rc3032469788@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032469788
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +            lib.makeLibraryPath [
> +              stdenv.cc.cc
> +              pam
> +              openssl
> +              zlib
> +            ]
> +          }"
> +      ''}

@yzhou216 I am not a deep OS specialist, but I've managed to set up a WSL environment with a NixOS (x86 CPU) on another machine and test my package there.

These lines are how an LLM suggested linking dynamic libraries to the binary that the MathWorks ships for Linux. 

This derivation now works on my ARM Mac and x86 Linux
