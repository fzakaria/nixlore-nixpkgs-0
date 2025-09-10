From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: fix tauri version mismatch
Date: Wed, 10 Sep 2025 16:26:28 +0000
Message-ID: <441436.rc2337284131@nixpkgs.nixlore.dev>
In-Reply-To: <441436.patch.5e5f6c23b69e@nixpkgs.nixlore.dev>
References: <441436@nixpkgs.nixlore.dev> <441436.patch.5e5f6c23b69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441436#discussion_r2337284131
X-GitHub-Login: dtomvan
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

The patch should probably get fetched, like this:
```
fetchpatch2 {
  url = "https://github.com/Abdenasser/neohtop/commit/bb84304ce99bff6344cb78053e2ed722f24737d4.patch";
  hash = "sha256-FSxk4baKsT7BMy45hIrCwYGQUaww+1VjWD7Srv5x/3s=";
}
```
