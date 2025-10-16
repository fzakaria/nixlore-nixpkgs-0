From: "simon-wg" <simon-wg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Thu, 16 Oct 2025 10:45:59 +0000
Message-ID: <452315.rc2435429520@nixpkgs.nixlore.dev>
In-Reply-To: <452315.rc2434466855@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.rc2434466855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2435429520
X-GitHub-Login: simon-wg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -3,30 +3,25 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    pushd monaspace-v${finalAttrs.version}/fonts/
> -    install -Dm644 frozen/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 otf/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff

There really is no legitimate purpose for having web fonts as packages though. 

They can't be used locally, and whenever someone wants web fonts for a website they are either packaged as assets, or even downloaded from a different source.

I legitimately think that there is not a single person using the packaged web fonts for this package, and looking at e.g. the arch package repo, they only have 3 woff2 packages, and one woff package.
