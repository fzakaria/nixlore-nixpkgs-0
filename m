From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odamex: 11.2.0 -> 12.1.0
Date: Sat, 17 Jan 2026 07:59:18 +0000
Message-ID: <479349.rc2700742143@nixpkgs.nixlore.dev>
In-Reply-To: <479349.patch.d919d30c4c62@nixpkgs.nixlore.dev>
References: <479349@nixpkgs.nixlore.dev> <479349.patch.d919d30c4c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479349#discussion_r2700742143
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -208,8 +197,9 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    homepage = "http://odamex.net/";
> +    homepage = "https://odamex.net";
>      description = "Client/server port for playing old-school Doom online";
> +    changelog = "https://github.com/odamex/odamex/blob/${finalAttrs.version}/CHANGELOG";

[This file](https://github.com/odamex/odamex/blob/stable/CHANGELOG) points to the GitHub releases, so let's just use those:


```suggestion
    changelog = "https://github.com/odamex/odamex/releases/tag/${finalAttrs.src.tag}";
```
