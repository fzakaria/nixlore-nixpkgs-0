From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii: 3.31 -> 3.32
Date: Mon, 23 Mar 2026 06:25:49 +0000
Message-ID: <502069.rc2973119712@nixpkgs.nixlore.dev>
In-Reply-To: <502069.rc2971452453@nixpkgs.nixlore.dev>
References: <502069@nixpkgs.nixlore.dev> <502069.rc2971452453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502069#discussion_r2973119712
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii/package.nix b/pkgs/by-name/as/ascii/package.nix
> @@ -8,25 +8,21 @@
> [...]
>  
> -  prePatch = ''
> -    sed -i -e "s|^PREFIX = .*|PREFIX = $out|" Makefile
> -  '';
> -
> -  preInstall = ''
> -    mkdir -vp "$out/bin" "$out/share/man/man1"
> +  installPhase = ''

> Either add `runHook <preInstall|postInstall>` here, or `makeFlags = [ "PREFIX=$out" ];`. (The latter seems cleaner to me.)

`$out` didn’t work, but `$(out)` did. Thanks.
