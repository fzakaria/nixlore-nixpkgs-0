From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-code: 1.0.126 -> 1.0.128
Date: Mon, 29 Sep 2025 02:01:59 +0000
Message-ID: <446609.rc2386518575@nixpkgs.nixlore.dev>
In-Reply-To: <446609.rc2386268279@nixpkgs.nixlore.dev>
References: <446609@nixpkgs.nixlore.dev> <446609.rc2386268279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446609#discussion_r2386518575
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -35,7 +36,14 @@ buildNpmPackage rec {
> [...]
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      version = finalAttrs.version;
> +      command = "HOME=$(mktemp --directory) claude --version";
> +    };

versionCheckHook don't support set HOME variable
