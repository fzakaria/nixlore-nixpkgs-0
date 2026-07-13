From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixtamal:_1.8.2_=E2=86=92_1.9.0?=
Date: Mon, 13 Jul 2026 15:49:10 +0000
Message-ID: <540464.rc3572067536@nixpkgs.nixlore.dev>
In-Reply-To: <540464.rc3567058228@nixpkgs.nixlore.dev>
References: <540464@nixpkgs.nixlore.dev> <540464.rc3567058228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540464#discussion_r3572067536
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -107,6 +106,8 @@ ocamlPackages.buildDunePackage (finalAttrs: {
>         --libdir="$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" \
>         nixtamal
>  
> +    cp -r "$src/meta" "$src/ncl" "$(find "$data/share" -mindepth 1 -maxdepth 1 -type d)"

```suggestion
    cp -r "$src/meta" "$src/ncl" "$(find "$data/share" -mindepth 1 -maxdepth 1 -type d | head -n1)"
```

or 

```suggestion
    cp -r "$src/meta" "$src/ncl" "$data/share"/*/
```

perhaps?
