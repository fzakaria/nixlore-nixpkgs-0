From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: fix permission issues
Date: Fri, 16 Oct 2026 18:26:05 +0000
Message-ID: <548313.rc4297973954@nixpkgs.nixlore.dev>
In-Reply-To: <548313.rc4297669234@nixpkgs.nixlore.dev>
References: <548313@nixpkgs.nixlore.dev> <548313.rc4297669234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548313#discussion_r4297973954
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

It's been some time since I've looked at this, but yes I want to believe i'm sure about the dot. This is confusing due to the string interpolation and potentially adding a chmod directly after the `cp`. This entire loop could probably get cleaned up at some point.
