From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wol: fix Darwin build with gnu17
Date: Fri, 03 Jul 2026 02:28:34 +0000
Message-ID: <519842.rc3517104925@nixpkgs.nixlore.dev>
In-Reply-To: <519842.patch.509a095d5fc7@nixpkgs.nixlore.dev>
References: <519842@nixpkgs.nixlore.dev> <519842.patch.509a095d5fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519842#discussion_r3517104925
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ./macos-10_7-getline.patch
>    ];
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    # wol's bundled gettext sources do not compile as gnu23 with Apple clang.

```suggestion
    # wol's bundled gettext sources do not compile as gnu23 with clang.
```
