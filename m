From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:30:27 +0000
Message-ID: <440273.rc2328001355@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326620750@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326620750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328001355
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -4,7 +4,7 @@
>    fetchurl,
>    mrustc,
>    mrustc-minicargo,
> -  llvm_12,
> +  #llvm_12,

For cases like these where I hope the packages can be revived and don’t want to immediately remove the valuable knowledge encoded in them from the tree, I’ve erred on the side of preserving as much of the original source as possible without breaking eval. This, nominally, documents that LLVM 12 was previously being used for this. I did similar for the TensorFlow source build.

However I don’t feel strongly about this and can adjust as desired. I think you can make an argument for removing files like these entirely, but my hope is that they signal something useful to people looking into things like “can I bootstrap Rust with our `mrustc` package?”, and might get picked up before they rot too heavily.
