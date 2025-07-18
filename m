From: "jaschutte" <jaschutte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mphidflash: init at version 1.8
Date: Fri, 18 Jul 2025 09:22:49 +0000
Message-ID: <426213.rc2215555410@nixpkgs.nixlore.dev>
In-Reply-To: <426213.rc2214530830@nixpkgs.nixlore.dev>
References: <426213@nixpkgs.nixlore.dev> <426213.rc2214530830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426213#discussion_r2215555410
X-GitHub-Login: jaschutte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mphidflash/package.nix b/pkgs/by-name/mp/mphidflash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildPhase = ''
> +    make mphidflash64
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp binaries/mphidflash-1.8-linux-64 $out/bin/mphidflash

That would require bringing in `installShellFiles` as a dependency, it also doesn't make the derivation any clearer as the the project's makefile doesn't work for Nix (it tries copying files to /usr/bin/...). So it'd need to be overwritten anyways and the installed command should be renamed `mphidflash`.

I did make it run `runHook {pre,post}Install` though
