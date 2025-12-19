From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: add `versionCheckHook`, enable fat LTO
Date: Fri, 19 Dec 2025 15:26:57 +0000
Message-ID: <463750.rc2635450485@nixpkgs.nixlore.dev>
In-Reply-To: <463750.rc2634631941@nixpkgs.nixlore.dev>
References: <463750@nixpkgs.nixlore.dev> <463750.rc2634631941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463750#discussion_r2635450485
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

After some tests it looks it does not cause issues on the reproducible build side indeed :) 


To stay aligned with upstream releases could we maybe use the profile they use for their own builds instead of overriding the settings ourselves?  
https://github.com/VirusTotal/yara-x/blob/v1.10.0/Cargo.toml#L118
