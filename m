From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: fix permission issues
Date: Fri, 16 Oct 2026 17:58:01 +0000
Message-ID: <548313.rc4297716290@nixpkgs.nixlore.dev>
In-Reply-To: <548313.rc3767030249@nixpkgs.nixlore.dev>
References: <548313@nixpkgs.nixlore.dev> <548313.rc3767030249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548313#discussion_r4297716290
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

Do any of you have a better option than what I've done in this PR? I wouldn't mind a cleaner solution.

Edit: Whoops, I just saw that jack suggested something months ago. I'll try that!
