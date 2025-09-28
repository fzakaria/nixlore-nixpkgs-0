From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-code: 1.0.126 -> 1.0.128
Date: Sun, 28 Sep 2025 18:45:52 +0000
Message-ID: <446609.rc2386268279@nixpkgs.nixlore.dev>
In-Reply-To: <446609.patch.745e31d84d8a@nixpkgs.nixlore.dev>
References: <446609@nixpkgs.nixlore.dev> <446609.patch.745e31d84d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446609#discussion_r2386268279
X-GitHub-Login: drupol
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

Please use `versionCheckHook` in place of `testers`.
