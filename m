From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: fix permission issues
Date: Mon, 17 Aug 2026 19:12:18 +0000
Message-ID: <548313.rc3798109156@nixpkgs.nixlore.dev>
In-Reply-To: <548313.rc3767030249@nixpkgs.nixlore.dev>
References: <548313@nixpkgs.nixlore.dev> <548313.rc3767030249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548313#discussion_r3798109156
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -130,7 +130,9 @@ buildNpmPackage (finalAttrs: {
>                 dir:
>                 "test -f ${dir}/.nix_skip_setup || { rm -${lib.optionalString (dir == ".next") "r"}f ${dir} && ${
>                   if (dir == ".next") then "cp -rd" else "ln -s"
> -               } ${placeholder "out"}/share/pangolin/${dir} .; }"
> +               } ${placeholder "out"}/share/pangolin/${dir} .${

Why does this need upstreamed? This seems like it would get the permissions change of this PR?
