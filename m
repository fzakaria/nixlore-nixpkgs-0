From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-findutils: 0.10.0 -> 0.11.0
Date: Wed, 11 Nov 2026 23:51:40 +0000
Message-ID: <586920.rc4544528456@nixpkgs.nixlore.dev>
In-Reply-To: <586920.patch.b591fe6994b6@nixpkgs.nixlore.dev>
References: <586920@nixpkgs.nixlore.dev> <586920.patch.b591fe6994b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586920#discussion_r4544528456
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
> @@ -43,15 +43,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.version}";
> +    changelog = "https://github.com/uutils/findutils/releases/tag/${finalAttrs.src.tag}";

Technically, it's the same, but I think this is cleaner, especially in case the tag ever changes.
