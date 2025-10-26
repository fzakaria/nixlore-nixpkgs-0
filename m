From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool-rust: 2.1.5 -> 3.0.0
Date: Sun, 26 Oct 2025 18:26:43 +0000
Message-ID: <455921.rc2463957520@nixpkgs.nixlore.dev>
In-Reply-To: <455921.rc2463906933@nixpkgs.nixlore.dev>
References: <455921@nixpkgs.nixlore.dev> <455921.rc2463906933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455921#discussion_r2463957520
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/languagetool-rust/package.nix b/pkgs/by-name/la/languagetool-rust/package.nix
> @@ -78,11 +85,13 @@ rustPlatform.buildRustPackage rec {
>        --zsh <($out/bin/ltrs completions zsh)
>    '';
> 
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

Updating the package via `maintainers/scripts/update.nix` requires `passthru.updateScript` to be set.
