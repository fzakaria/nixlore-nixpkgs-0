From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: fix permission issues
Date: Sat, 15 Aug 2026 17:43:27 +0000
Message-ID: <548313.rc3789896659@nixpkgs.nixlore.dev>
In-Reply-To: <548313.rc3767030249@nixpkgs.nixlore.dev>
References: <548313@nixpkgs.nixlore.dev> <548313.rc3767030249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548313#discussion_r3789896659
X-GitHub-Login: michaelvanstraten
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

I have this in my personal overrides that I need to upstream:

```nix
          package = pkgs.fosrl-pangolin.overrideAttrs (
            final: prev: {
              postInstall = (prev.postInstall or "") + ''
                rm -rf $out/share/pangolin/.next/cache
                ln -s /var/cache/pangolin $out/share/pangolin/.next/cache
              '';
            }
          );
```
