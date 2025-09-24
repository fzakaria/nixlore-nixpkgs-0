From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gops: install shell completions
Date: Wed, 24 Sep 2025 05:00:28 +0000
Message-ID: <445613.rc2374338402@nixpkgs.nixlore.dev>
In-Reply-To: <445613.patch.443b4da3aaca@nixpkgs.nixlore.dev>
References: <445613@nixpkgs.nixlore.dev> <445613.patch.443b4da3aaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445613#discussion_r2374338402
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gops/package.nix b/pkgs/by-name/go/gops/package.nix
> @@ -18,7 +20,18 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-ptC2G7cXcAjthJcAXvuBqI2ZpPuSMBqzO+gJiyaAUP0=";
>  
> -  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    installShellFiles

wont work, `*chechInputs` are for `checkPhase` only, put it into `nativeBuildInputs` instead
