From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii: 3.31 -> 3.32
Date: Sun, 22 Mar 2026 12:13:15 +0000
Message-ID: <502069.rc2971452453@nixpkgs.nixlore.dev>
In-Reply-To: <502069.patch.04580fc37da7@nixpkgs.nixlore.dev>
References: <502069@nixpkgs.nixlore.dev> <502069.patch.04580fc37da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502069#discussion_r2971452453
X-GitHub-Login: bjornfor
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

Either add `runHook <preInstall|postInstall>` here, or `makeFlags = [ "PREFIX=$out" ];`. (The latter seems cleaner to me.)
