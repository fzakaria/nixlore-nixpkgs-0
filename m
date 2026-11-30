From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: add patch to fix CVE-2026-115905
Date: Mon, 30 Nov 2026 11:38:16 +0000
Message-ID: <595484.rc4738613061@nixpkgs.nixlore.dev>
In-Reply-To: <595484.rc4738607244@nixpkgs.nixlore.dev>
References: <595484@nixpkgs.nixlore.dev> <595484.rc4738607244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595484#discussion_r4738613061
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
> @@ -26,7 +26,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-L7M1/nGDiB4D+yX1cjQ7mqNQ7YuC1BctLXEvnNjPz7A=";
>    };
>  
> -  cargoHash = "sha256-ZyxYe7O+XDcSuWGBACv3F8FNmdCfHwVUrwx34E1a5es=";
> +  cargoPatches = [
> +    # Upgrade the zip crate to at least version 9.1 due to several CVEs
> +    ./fix-for-CVE-2026-115905.patch

It's behind a bot challenge :/// and I made the mistake of committing the spec file update and the patch into a single commit
