From: "jakumule" <jakumule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbz: 1.2.15 -> 2.0.2
Date: Wed, 05 Aug 2026 20:29:26 +0000
Message-ID: <542241.rc3723798678@nixpkgs.nixlore.dev>
In-Reply-To: <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
References: <542241@nixpkgs.nixlore.dev> <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542241#discussion_r3723798678
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -1,99 +1,111 @@
> [...]
> -  };
> +  # Build only the app binary, not every workspace member.
> +  cargoBuildFlags = [
> +    "-p"
> +    "qbz"
> +  ];
>  
>    env.LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";

Are you really sure that it’s necessary here I can compile the program without
