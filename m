From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: fix build with kernel >= 6.19
Date: Mon, 04 May 2026 17:00:16 +0000
Message-ID: <514928.rc3183122959@nixpkgs.nixlore.dev>
In-Reply-To: <514928.patch.60d68c19f9ac@nixpkgs.nixlore.dev>
References: <514928@nixpkgs.nixlore.dev> <514928.patch.60d68c19f9ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514928#discussion_r3183122959
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
> @@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
>  
>    inherit (opensnitch) src;
>  
> +  patches = [
> +    (fetchpatch2 {

Small note: I believe fetchpatch2 has some issues and personally dislike using it where not explicitly necessary. That does however fall within "unwritten style guides", and consensus is murky at best, so i can't/won't block on this.
