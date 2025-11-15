From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: fix failing build
Date: Sat, 15 Nov 2025 12:03:07 +0000
Message-ID: <461888.rc2529846250@nixpkgs.nixlore.dev>
In-Reply-To: <461888.patch.b7fe69eefaf8@nixpkgs.nixlore.dev>
References: <461888@nixpkgs.nixlore.dev> <461888.patch.b7fe69eefaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461888#discussion_r2529846250
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kallisto/package.nix b/pkgs/by-name/ka/kallisto/package.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-hfdeztEyHvuOnLS71oSv8sPqFe2UCX5KlANqrT/Gfx8=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt ext/bifrost/CMakeLists.txt \
> +      --replace-warn "required(VERSION 3.0.0)" "required(VERSION 3.6.0)"

From #445447:

> Versions older than <3.5 are unsupported by cmake 4. Versions between 3.5<=version<3.10 are deprecated and will lose support in a bit. The goal is to bump cmake compat version to at least 3.10+ so we won't have the same issues in half a year again.
> If you are authoring patches, prefer bumping straight to 3.10.
```suggestion
      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
```
