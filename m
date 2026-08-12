From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: fix permission issues
Date: Wed, 12 Aug 2026 13:53:33 +0000
Message-ID: <548313.rc3767030249@nixpkgs.nixlore.dev>
In-Reply-To: <548313.patch.8d7676cf5284@nixpkgs.nixlore.dev>
References: <548313@nixpkgs.nixlore.dev> <548313.patch.8d7676cf5284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548313#discussion_r3767030249
X-GitHub-Login: jackrosenberg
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

try install -Dm 770 here instead of the double check if it's `.next` :)
