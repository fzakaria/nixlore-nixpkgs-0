From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:26:00 +0000
Message-ID: <504524.rc3022849323@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022849323
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    llvm-ar crs libbase91.a base91.o
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/include
> +    cp libbase91.so libbase91.a $out/lib/
> +    cp base91.h $out/include/
> +  '';

The PR description says man pages (basE91.3, basE91_encode.3, etc.) should be produced/installed, but the installPhase only installs the library and header. If the upstream release includes these manpages, please install them into `$out/share/man/man3` (and add a `man` output if this repo uses split outputs). Otherwise, the PR description/test plan should be updated to match what the derivation actually installs.
