From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kio-s3: init at 1.0.2
Date: Sun, 09 Aug 2026 07:03:04 +0000
Message-ID: <549621.rc3742970160@nixpkgs.nixlore.dev>
In-Reply-To: <549621.rc3723081463@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev> <549621.rc3723081463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621#discussion_r3742970160
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-s3/default.nix b/pkgs/kde/misc/kio-s3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  extraNativeBuildInputs = [ pkg-config ];
> +  extraBuildInputs = [
> +    aws-sdk-cpp
> +    kcmutils
> +  ];
> +
> +  meta = {
> +    license = with lib.licenses; [

Skimmed over the scripts, licenses are only generated for packages with generated sources, which are found under the `frameworks/`, `release-service/` (gear) and `plasma/` folders of https://download.kde.org/stable/. 

Packages like `kio-s3` or even `kio-fuse` are in entirely different folders. Maybe the maintainer scripts could generate a fourth file `others.json` for isolated packages ? Note that it would impact all of the manual entries within `kdePackages`
