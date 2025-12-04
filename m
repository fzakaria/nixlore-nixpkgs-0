From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Thu, 04 Dec 2025 15:26:13 +0000
Message-ID: <467556.rc2589526559@nixpkgs.nixlore.dev>
In-Reply-To: <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
References: <467556@nixpkgs.nixlore.dev> <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556#discussion_r2589526559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -155,16 +155,24 @@ stdenv.mkDerivation {
>    ''
>    + lib.optionalString enableClient ''
>      pushd ../Arc
> -    gradle jnigenBuild
> +    # added for v153: exclusion of unsupported platforms in jnigenBuild
> +    # otherwise: build errors because their native build tools aren't available

```suggestion
    # unsupported platforms need to be excluded because their native build tools aren't available
```
