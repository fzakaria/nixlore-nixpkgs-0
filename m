From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Thu, 16 Oct 2025 03:36:58 +0000
Message-ID: <452315.rc2434466855@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2434466855
X-GitHub-Login: drupol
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

I don't really know if removing the woff version is a good idea yet. Even if this is not used on desktop it may be used for some other things. I would not remove it.
