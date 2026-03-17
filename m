From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: add gitleaks.toml configuration to package outputs
Date: Tue, 17 Mar 2026 07:27:43 +0000
Message-ID: <466763.rc2944880902@nixpkgs.nixlore.dev>
In-Reply-To: <466763.rc2594907441@nixpkgs.nixlore.dev>
References: <466763@nixpkgs.nixlore.dev> <466763.rc2594907441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2944880902
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
> @@ -36,6 +36,9 @@ buildGoModule rec {
>    nativeCheckInputs = [ git ];
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    mkdir -p "$out/etc"
> +    cp config/gitleaks.toml $out/etc/gitleaks.toml

Absolutely solves the problem, I didn't know this existed!
