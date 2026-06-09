From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duperemove: modernize
Date: Tue, 09 Jun 2026 18:54:56 +0000
Message-ID: <529955.rc3383100532@nixpkgs.nixlore.dev>
In-Reply-To: <529955.patch.f1faebd11060@nixpkgs.nixlore.dev>
References: <529955@nixpkgs.nixlore.dev> <529955.patch.f1faebd11060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529955#discussion_r3383100532
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
> @@ -46,15 +55,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
>    };

Good catch! This is a classic case of broken recursion.
