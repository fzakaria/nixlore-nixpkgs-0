From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Sat, 20 Sep 2025 15:08:51 +0000
Message-ID: <444622.rc2365674122@nixpkgs.nixlore.dev>
In-Reply-To: <444622.patch.ff7a25fd8b11@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev> <444622.patch.ff7a25fd8b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#discussion_r2365674122
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    sourceRoot = ".";
>  
> +  fixupPhase = ''

Do not rewrite phases unless absolutely necessary (like when Makefile has no `install` target), use hooks first:
```suggestion
  postInstall = ''
```
(or `postFixup`)

Especially do not rewrite `fixupPhase`, it does a lot of useful things to nixify the package
