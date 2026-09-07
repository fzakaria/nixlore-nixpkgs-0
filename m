From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper8: fix build failure on `*-linux` platforms
Date: Mon, 07 Sep 2026 22:43:08 +0000
Message-ID: <556857.rc3952953270@nixpkgs.nixlore.dev>
In-Reply-To: <556857.patch.dffd2cefefa8@nixpkgs.nixlore.dev>
References: <556857@nixpkgs.nixlore.dev> <556857.patch.dffd2cefefa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556857#discussion_r3952953270
X-GitHub-Login: pbsds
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

is this required? wouldn't nativeBuildInputs suffice?
