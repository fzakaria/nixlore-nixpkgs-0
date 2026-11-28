From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Sat, 28 Nov 2026 21:53:48 +0000
Message-ID: <565775.rc4728953896@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.2f730cd5825f@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.2f730cd5825f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4728953896
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
> @@ -64,6 +69,9 @@ stdenv.mkDerivation {
>  
>    inherit (source) src;
>  
> +  __structuredAttrs = lib.versionAtLeast featureVersion "27";

```suggestion
  __structuredAttrs = atLeast27;
```
could you introduce this variable next to atLeast21 and atLeast23 and use it for all occurrences of `lib.versionAtLeast featureVersion "27"`
