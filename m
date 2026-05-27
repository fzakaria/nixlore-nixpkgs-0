From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmobile: 0.7.0 -> 0.7.1, fix `LIBEXECDIR` being exported in public header
Date: Wed, 27 May 2026 10:50:12 +0000
Message-ID: <522361.rc3310325349@nixpkgs.nixlore.dev>
In-Reply-To: <522361.patch.ad4dd07eb657@nixpkgs.nixlore.dev>
References: <522361@nixpkgs.nixlore.dev> <522361.patch.ad4dd07eb657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522361#discussion_r3310325349
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
> @@ -13,21 +13,30 @@
> [...]
> -    hash = "sha256-zAF/9FQwpb6xiKRqfhWI/3lBwiDOEDu+TNkIJpEdbYY=";
> +    hash = "sha256-RXkH+48WzACgNcIROlSTSO4l/ujWVHJDG+Xtk4k7Rdw=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "dont-set-libexecdir.patch";
> +      url = "https://gitlab.gnome.org/World/Phosh/gmobile/-/merge_requests/110.patch";

```suggestion
      url = "https://gitlab.gnome.org/World/Phosh/gmobile/-/commit/b085e13898edddf31b6da8c8fc4119bb2cb59c38.patch";
```
Nit: Good practice to link to commits since PR diffs can change
