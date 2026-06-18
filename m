From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:29:29 +0000
Message-ID: <527821.rc3435406571@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.20091f10e198@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.20091f10e198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435406571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
> @@ -1,32 +1,46 @@
> [...]
> +  ];
> +
> +  env = {
> +    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +    BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
> +      "-I${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.release_version}/include"
> +      "-I${nftables}/include"
> +      "-I${stdenv.cc.libc.dev}/include"

Please use lib.getLib and lib.getDev here
