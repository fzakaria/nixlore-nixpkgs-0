From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jimtcl: 0.82 -> 0.84
Date: Fri, 17 Jul 2026 10:08:46 +0000
Message-ID: <542884.rc3602260272@nixpkgs.nixlore.dev>
In-Reply-To: <542884.patch.750770bcfe61@nixpkgs.nixlore.dev>
References: <542884@nixpkgs.nixlore.dev> <542884.patch.750770bcfe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542884#discussion_r3602260272
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
> @@ -17,10 +17,19 @@
> [...]
>  
> +  # OpenOCD needs JimTcl 0.82 and fails to build with the latest version (0.84).
> +  # When updating OpenOCD, check which JimTcl version its jimtcl submodule uses.
> +  jimtcl_0_82 = jimtcl.overrideAttrs (oldAttrs: rec {
> +    version = "0.82";
> +    src = oldAttrs.src.override {
> +      rev = version;
> +      sha256 = "sha256-CDjjrxpoTbLESAbCiCjQ8+E/oJP87gDv9SedQOzH3QY=";

while we are at it we should migrate to `tag` and `hash`
