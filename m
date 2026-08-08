From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kio-s3: init at 1.0.2
Date: Sat, 08 Aug 2026 21:53:47 +0000
Message-ID: <549621.rc3741747123@nixpkgs.nixlore.dev>
In-Reply-To: <549621.patch.16ed75137d40@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev> <549621.patch.16ed75137d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621#discussion_r3741747123
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-s3/default.nix b/pkgs/kde/misc/kio-s3/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  mkKdeDerivation,
> +  fetchurl,
> +  pkg-config,
> +  aws-sdk-cpp,
> +  aws-sdk-cpp-s3 ? aws-sdk-cpp.override { apis = [ "s3" ]; },

This should probably be a let-in binding, otherwise `override` will behave weird
