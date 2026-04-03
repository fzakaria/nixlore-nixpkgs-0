From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:17:56 +0000
Message-ID: <506150.rc3032486400@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032486400
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +          --set NIX_LD_LIBRARY_PATH "${
> +            lib.makeLibraryPath [
> +              stdenv.cc.cc
> +              pam
> +              openssl
> +              zlib
> +            ]
> +          }"

The wrapper sets `NIX_LD`/`NIX_LD_LIBRARY_PATH`, but the binary’s ELF interpreter is set to glibc’s dynamic linker (`stdenv.cc.bintools.dynamicLinker`), which does not consult these variables. If the intent is to provide runtime library search paths, use `LD_LIBRARY_PATH`/`patchelf --set-rpath` (or `autoPatchelfHook`) instead; otherwise this wrapper is misleading and may not fix missing-library failures.
