From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Mon, 27 Jul 2026 00:28:08 +0000
Message-ID: <546052.rc3653798167@nixpkgs.nixlore.dev>
In-Reply-To: <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3653798167
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -45,14 +54,15 @@ let
> [...]
> +let
> +  # Avoid allocating `{ }` for every package.
> +  flippedCallPackage = flip self.callPackage { };
> +  callPackageForFile =
> +    if ignoreNonExistentPackageFile then
> +      _name: file: if pathExists file then flippedCallPackage file else null
> +    else
> +      _name: file: flippedCallPackage file;

This can be reduced to `_name: flippedCallPackage;`
