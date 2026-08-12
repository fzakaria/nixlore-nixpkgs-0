From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Wed, 12 Aug 2026 18:09:02 +0000
Message-ID: <551111.rc3769084011@nixpkgs.nixlore.dev>
In-Reply-To: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3769084011
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  gimp,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

(This is a suggestion and *not* a blocking change)
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
This is a lighter-weight version of stdenv for when you don't need to do any C compilation.  It often makes things simpler to deal with and relies on fewer dependencies.
