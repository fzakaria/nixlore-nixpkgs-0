From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: fix tauri version mismatch
Date: Wed, 10 Sep 2025 18:29:01 +0000
Message-ID: <441436.rc2337581851@nixpkgs.nixlore.dev>
In-Reply-To: <441436.rc2337284131@nixpkgs.nixlore.dev>
References: <441436@nixpkgs.nixlore.dev> <441436.rc2337284131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441436#discussion_r2337581851
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -31,7 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-t0REXcsy9XIIARiI7lkOc5lO/ZSL50KOUK+SMsXpjdM=";
>    };
>  
> -  cargoHash = "sha256-nFWF1ER3vk1G/MBw8to+lDJAv6HJNobhdPXV0hVERFE=";
> +  cargoPatches = [
> +    # Remove when https://github.com/Abdenasser/neohtop/pull/187 is released
> +    ./tauri-version.patch
> +  ];

Unfortunately, the latest upstream revision and the one that we ship have diverged quite a bit, so the upstream patch version will fail to get applied.
