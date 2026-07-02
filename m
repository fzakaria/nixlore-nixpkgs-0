From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wol: fix Darwin build with gnu17
Date: Thu, 02 Jul 2026 06:11:35 +0000
Message-ID: <519842.rc3510845821@nixpkgs.nixlore.dev>
In-Reply-To: <519842.patch.509a095d5fc7@nixpkgs.nixlore.dev>
References: <519842@nixpkgs.nixlore.dev> <519842.patch.509a095d5fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519842#discussion_r3510845821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ./macos-10_7-getline.patch
>    ];
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {

```suggestion
  env = lib.optionalAttrs stdenv.hostPlatform.isClang {
```
