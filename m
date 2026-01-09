From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 09 Jan 2026 12:24:41 +0000
Message-ID: <452978.rc2676004765@nixpkgs.nixlore.dev>
In-Reply-To: <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2676004765
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -104,15 +114,31 @@ rustPlatform.buildRustPackage {
> [...]
> +  // lib.optionalAttrs (includeIntepreter || includeForge || includeLSP) {
> +    mainProgram =
> +      if includeIntepreter then
> +        "steel"
> +      else if includeLSP then
> +        "steel-language-server"
> +      else
> +        "forge";

shouldn't be optional
