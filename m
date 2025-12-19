From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: add `versionCheckHook`, enable fat LTO
Date: Fri, 19 Dec 2025 10:30:49 +0000
Message-ID: <463750.rc2634631941@nixpkgs.nixlore.dev>
In-Reply-To: <463750.patch.581c3f71d42e@nixpkgs.nixlore.dev>
References: <463750@nixpkgs.nixlore.dev> <463750.patch.581c3f71d42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463750#discussion_r2634631941
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
> @@ -23,6 +22,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-CT+walpFIFTaO480ATHO1E38K9Tw14QqLRYzztWQmeA=";
>  
> +  CARGO_PROFILE_RELEASE_LTO = "fat";
> +  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";

This should probably be split in another PR.

Last time I checked fat LTO was breaking reproducible builds in some circumstances. Is that still the case?

Also it severely increase the build time, is it really worth it in comparison to the default thin local LTO?
