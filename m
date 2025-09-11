From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: 2.9.1b-> 2.9.1b-unstable-2025-05-12
Date: Thu, 11 Sep 2025 23:12:19 +0000
Message-ID: <442226.rc2342553467@nixpkgs.nixlore.dev>
In-Reply-To: <442226.patch.078e0d1eaf05@nixpkgs.nixlore.dev>
References: <442226@nixpkgs.nixlore.dev> <442226.patch.078e0d1eaf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442226#discussion_r2342553467
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
> @@ -43,28 +39,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> -
>    hardeningDisable = [ "format" ];
>  
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> +  # version number output does not match due to unstable
> +  doInstallCheck = false;

you can do something like I did in https://github.com/NixOS/nixpkgs/commit/3cea104d9e39ca9b455385896cb914b7ba8e452f to finesse this
