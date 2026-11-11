From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: build fix -> pinned buildGoModule to version 1.26
Date: Wed, 11 Nov 2026 17:59:43 +0000
Message-ID: <586418.rc4541460720@nixpkgs.nixlore.dev>
In-Reply-To: <586418.patch.d90390cc12fa@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev> <586418.patch.d90390cc12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418#discussion_r4541460720
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -40,6 +43,13 @@ buildGoModule (finalAttrs: {
>  
>    subPackages = [ "cmd/stash" ];
>  
> +  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
> +
> +  preConfigure = ''
> +    # This should fix the error Message "failed to create modcache index dir: mkdir /homeless-shelter: permission denied"
> +    writableTmpDirAsHome

This part isn't necessary, the hook triggers automatically by being in `nativeBuildInputs` :)
