From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 20:04:07 +0000
Message-ID: <306159.rc1578458040@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575946300@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575946300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1578458040
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    # the makefile tries to set the ownership of a file to root.
> +    # this will fail, but files are owned by root anyways.
> +    postPatch = "sed -ie 's/-o root//' Makefile";
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      make build

we need to use `make build` instead of the default buildPhase, as the latter doesn't put the compiled binary where `make install` expects it to be.  breaking the upstream's assumption that `make install` will always be run after `make build` seems much more fragile and likely to break in the future.
