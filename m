From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libzdb: 3.4.1 -> 3.5.0, adopt; opendkim: mark insecure, adopt
Date: Mon, 16 Feb 2026 14:56:21 +0000
Message-ID: <489486.rc2812825529@nixpkgs.nixlore.dev>
In-Reply-To: <489486.patch.3023c5bbf05c@nixpkgs.nixlore.dev>
References: <489486@nixpkgs.nixlore.dev> <489486.patch.3023c5bbf05c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489486#discussion_r2812825529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzdb/package.nix b/pkgs/by-name/li/libzdb/package.nix
> @@ -1,26 +1,51 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://www.tildeslash.com/libzdb/dist/libzdb-${finalAttrs.version}.tar.gz";
> -    sha256 = "sha256-W0Yz/CoWiA93YZf0BF9i7421Bi9jAw+iIQEdS4XXNss=";
> +  src = fetchFromBitbucket {
> +    owner = "tildeslash";
> +    repo = "libzdb";
> +    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";

```suggestion
    tag = "release-${lib.replaceString "." "-" finalAttrs.version}";
```
