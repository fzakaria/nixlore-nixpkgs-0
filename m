From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: fix build with kernel >= 6.19
Date: Thu, 30 Apr 2026 02:31:55 +0000
Message-ID: <514928.rc3165314205@nixpkgs.nixlore.dev>
In-Reply-To: <514928.patch.60d68c19f9ac@nixpkgs.nixlore.dev>
References: <514928@nixpkgs.nixlore.dev> <514928.patch.60d68c19f9ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514928#discussion_r3165314205
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
> @@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
> [...]
>    inherit (opensnitch) src;
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # fixes build failures on kernel >= 6.19 (#490127)
> +      # remove when added to a release
> +      name = "fix-kernel-6.19-build.patch";
> +      stripLen = 1;

needed bc of `sourceRoot`
