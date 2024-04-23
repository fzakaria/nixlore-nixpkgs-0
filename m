From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:29:33 +0000
Message-ID: <306159.rc1575946300@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575946300
X-GitHub-Login: SuperSandro2000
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

This could easily fail with how we use buildRustPackage. We should probably call ``./scripts/build-polkit-policy.sh`` by hand in postBuild
