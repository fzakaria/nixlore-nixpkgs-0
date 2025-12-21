From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix build on Darwin
Date: Sun, 21 Dec 2025 18:39:58 +0000
Message-ID: <472722.rc2638024509@nixpkgs.nixlore.dev>
In-Reply-To: <472722.patch.a3bed3f49373@nixpkgs.nixlore.dev>
References: <472722@nixpkgs.nixlore.dev> <472722.patch.a3bed3f49373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472722#discussion_r2638024509
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -197,7 +198,10 @@ stdenv.mkDerivation rec {
>  
>    nativeInstallCheckInputs = [
>      versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/darktable-cli";

Why are we checking `darktable-cli` and not just `darktable`?
