From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: 2.9.1b-> 2.9.1b-unstable-2025-05-12
Date: Thu, 11 Sep 2025 23:13:51 +0000
Message-ID: <442226.rc2342555523@nixpkgs.nixlore.dev>
In-Reply-To: <442226.patch.078e0d1eaf05@nixpkgs.nixlore.dev>
References: <442226@nixpkgs.nixlore.dev> <442226.patch.078e0d1eaf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442226#discussion_r2342555523
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
> @@ -43,28 +39,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> +  # version number output does not match due to unstable
> +  doInstallCheck = false;
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

Unsure this is wanted; we prefer not having unstable packages unless there's some reason to do so, and this is basically saying "every time there's a commit, update this package"...
