From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 02:52:55 +0000
Message-ID: <545814.rc3651605233@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.9c3c096a7739@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.9c3c096a7739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651605233
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
> @@ -24,6 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-n+Tj1zrCzAZ/7k+ZK9Wbw1L9xXZhkrOtGudZFvcDdPo=";
>  
> +  # No upstream fix exists yet; avoid embedding the build machine's wall-clock time.
> +  patches = [ ./use-source-date-epoch.patch ];

I'll move this into my PR, though this should be upstreamed.
I made an issue [here](https://github.com/freenet/freenet-core/issues/4935)
