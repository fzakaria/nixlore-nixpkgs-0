From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: add gitleaks.toml configuration to package outputs
Date: Tue, 16 Dec 2025 10:42:14 +0000
Message-ID: <466763.rc2622741869@nixpkgs.nixlore.dev>
In-Reply-To: <466763.rc2594907441@nixpkgs.nixlore.dev>
References: <466763@nixpkgs.nixlore.dev> <466763.rc2594907441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2622741869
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

> This should be outside of the condition since it doesn't require you to execute the binary.

Very good point, thank you! I've moved it out of the conditional string.

> Also I wonder if the program can pick it up automatically?

gitleaks will automatically default to this gitleaks.toml if no config flag is provided. I'm adding this config to the outputs of the package to make it easier to add rules to the default config. Without the output, you need to copy the whole gitleaks.toml to your codebase. Using the new output you can concatenate additional rules to the default config.
