From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-lts: fix check failure
Date: Thu, 23 Oct 2025 16:18:28 +0000
Message-ID: <454941.rc2455864038@nixpkgs.nixlore.dev>
In-Reply-To: <454941.patch.e1fcdad92436@nixpkgs.nixlore.dev>
References: <454941@nixpkgs.nixlore.dev> <454941.patch.e1fcdad92436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454941#discussion_r2455864038
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -83,6 +84,14 @@ buildGoModule rec {
>  
>    patches = [
>      ./static-root-path.patch
> +  ]
> +  ++ lib.optionals lts [
> +    (fetchpatch2 {

```suggestion
    (fetchpatch {
```
shouldn't this be fetchpatch because the patch contains short commit hashes?
