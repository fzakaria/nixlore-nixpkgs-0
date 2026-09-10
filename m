From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper8: fix build failure on `*-linux` platforms
Date: Thu, 10 Sep 2026 03:27:55 +0000
Message-ID: <556857.rc3975173974@nixpkgs.nixlore.dev>
In-Reply-To: <556857.rc3952953270@nixpkgs.nixlore.dev>
References: <556857@nixpkgs.nixlore.dev> <556857.rc3952953270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556857#discussion_r3975173974
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
> @@ -15,15 +23,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  cargoHash = "sha256-AQAWGmzixDFfL7wqJJXCvNSYojVtYHRP0zqdj0C8JRE=";
> +  env = {
> +    OPENSSL_DIR = lib.getDev openssl;
> +    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +  };
> +
> +  depsBuildBuild = [

fixed
