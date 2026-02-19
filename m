From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figtree: init at 2.0.3
Date: Thu, 19 Feb 2026 02:20:09 +0000
Message-ID: <473902.rc2825369323@nixpkgs.nixlore.dev>
In-Reply-To: <473902.patch.6c40295729e8@nixpkgs.nixlore.dev>
References: <473902@nixpkgs.nixlore.dev> <473902.patch.6c40295729e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473902#discussion_r2825369323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figtree/package.nix b/pkgs/by-name/fi/figtree/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    find $src/${finalAttrs.sourceRoot} -type f -iname '*.ttf' | while read f; do
> +      d="$out/share/fonts/truetype/figtree/$(basename "$f")"
> +      install -Dm644 -D "$f" "$d"
> +    done
> +    find $src/${finalAttrs.sourceRoot} -type f -iname '*.otf' | while read f; do

Please use relative directories as otherwise patches or things done in postPatch or postUnpack are not working for those files.
