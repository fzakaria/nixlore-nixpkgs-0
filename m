From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {_2ship2harkinian,shipwright,lighthouse-bk64,spaghettikart}: simplify fetchFromGithub
Date: Sun, 06 Dec 2026 23:26:54 +0000
Message-ID: <598488.rc4819430106@nixpkgs.nixlore.dev>
In-Reply-To: <598488.patch.06185227ee39@nixpkgs.nixlore.dev>
References: <598488@nixpkgs.nixlore.dev> <598488.patch.06185227ee39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598488#discussion_r4819430106
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
> @@ -110,14 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-f8/rcvx6rKAwwuT8FOPvJdIkvs56d5rEKy3jxXPKzUc=";
>      fetchSubmodules = true;
> -    deepClone = true;
> -    postFetch = ''
> +    postCheckout = ''
>        cd $out
>        (git describe --tags HEAD 2>/dev/null || echo "") > PROJECT_VERSION
>        git log --pretty=format:%h -1 > PROJECT_VERSION_PATCH

Just so you know, the abbreviation character count dropped from 8 to 7 when dropping `deepClone = true`, which is why the FOD hash changed.

Either is okay for me as long as it builds.
