From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix build on Darwin
Date: Mon, 22 Dec 2025 20:03:56 +0000
Message-ID: <472722.rc2641094389@nixpkgs.nixlore.dev>
In-Reply-To: <472722.rc2638024509@nixpkgs.nixlore.dev>
References: <472722@nixpkgs.nixlore.dev> <472722.rc2638024509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472722#discussion_r2641094389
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

I have no idea why that happens... we're running `darktable --verison` as a test? 

I've inquired with the devs to see if there is anything in darktable that'd trigger this.

For me, checking `darktable-cli` feels wrong.
