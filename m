From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: fix build with kernel >= 6.19
Date: Mon, 04 May 2026 17:29:13 +0000
Message-ID: <514928.rc3183288036@nixpkgs.nixlore.dev>
In-Reply-To: <514928.rc3183122959@nixpkgs.nixlore.dev>
References: <514928@nixpkgs.nixlore.dev> <514928.rc3183122959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514928#discussion_r3183288036
X-GitHub-Login: eclairevoyant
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

The main issue around hash instability is fixed by `?full_index=1` - included here. (Only works on GH afaik.)
