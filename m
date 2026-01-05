From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox{,-engine}: 0.25.0 -> 0.25.1; voicevox-core: update modelVersion 0.16.1 -> 0.16.3
Date: Mon, 05 Jan 2026 18:40:57 +0000
Message-ID: <477191.rc2662461033@nixpkgs.nixlore.dev>
In-Reply-To: <477191.rc2662413903@nixpkgs.nixlore.dev>
References: <477191@nixpkgs.nixlore.dev> <477191.rc2662413903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477191#discussion_r2662461033
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
> @@ -77,6 +77,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>        # convert multipart zip archive into single file
>        python scripts/merge_vvm.py
> +
> +      # Exclude VOICEVOX Nemo models
> +      rm vvms/n*

Upstream also does it in their CI.
The VOICEVOX Nemo models have been merged into the main vvm repo, but they are unused in the base main VOICEVOX app.
