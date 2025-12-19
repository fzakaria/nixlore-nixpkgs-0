From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: add `versionCheckHook`, enable fat LTO
Date: Fri, 19 Dec 2025 13:06:19 +0000
Message-ID: <463750.rc2635045205@nixpkgs.nixlore.dev>
In-Reply-To: <463750.rc2634631941@nixpkgs.nixlore.dev>
References: <463750@nixpkgs.nixlore.dev> <463750.rc2634631941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463750#discussion_r2635045205
X-GitHub-Login: jpds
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

> Last time I checked fat LTO was breaking reproducible builds in some circumstances. Is that still the case?

I'm only aware of this being the case with C-based LTO - not Rust. We have this enabled for `nixos-init` and `switch-to-configuration-ng` (and also a number of Rust based apps).

> Also it severely increase the build time, is it really worth it in comparison to the default thin local LTO?

This is subjective - but from the perspective Linux distro - I'd rather have a slightly longer build time in Hydra and ship a fully optimized binary to the binary cache and end-users.

Also, as an end-user - if I'm running this with multiple malware signatures across gigabytes of data to search through - I'd also want to use an optimized binary (on top of optimizing across all crates rather than just the local one).

And upstream even provide this as a profile target: https://github.com/VirusTotal/yara-x/blob/e098445e76eb47d6141912487a4a8fcd9c8b65e5/Cargo.toml#L117-L125
