From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix build against cmake 4
Date: Tue, 07 Oct 2025 19:44:18 +0000
Message-ID: <449358.rc2411716665@nixpkgs.nixlore.dev>
In-Reply-To: <449358.patch.1cfa81335172@nixpkgs.nixlore.dev>
References: <449358@nixpkgs.nixlore.dev> <449358.patch.1cfa81335172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449358#discussion_r2411716665
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
> @@ -76,6 +77,20 @@ stdenv.mkDerivation rec {
>      hash = "sha256-gqdaVvgNfCN40ZO/9y8+vTeIJPSq6udKxYZ/MAi4ZMM=";
>    };
>  
> +  patches = [
> +    # upstreamed patches required to build against cmake 4.0; remove with next release update.
> +    (fetchpatch2 {

```suggestion
    (fetchpatch {
```
Nit: `fetchpatch2` has dumb pitfalls, `fetchpatch` should be preferred if possible.
You did do `?full_index=1`, so the pitfalls are mitigated - that is why this is a nit, this works, but is not super nice.
