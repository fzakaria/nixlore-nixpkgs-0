From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Tue, 04 Nov 2025 06:59:42 +0000
Message-ID: <457704.rc2488930445@nixpkgs.nixlore.dev>
In-Reply-To: <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2488930445
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -32,13 +32,21 @@
>    enableN320 ? true,
>    enableE300 ? true,
>    enableE320 ? true,
> +  llvmPackages_20,

Could you please move this argument upwards near `stdenv`? There is a sort of category division of the various arguments and this breaks this division.
