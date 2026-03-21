From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fix build
Date: Sat, 21 Mar 2026 10:25:49 +0000
Message-ID: <501899.rc2969422264@nixpkgs.nixlore.dev>
In-Reply-To: <501899.rc2969417381@nixpkgs.nixlore.dev>
References: <501899@nixpkgs.nixlore.dev> <501899.rc2969417381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501899#discussion_r2969422264
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -89,16 +89,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  postPatch =
>      # Nixpkgs is taking the version from `chromadb_rust_bindings` which is versioned independently
> -    substituteInPlace pyproject.toml \
> -      --replace-fail "dynamic = [\"version\"]" "version = \"${finalAttrs.version}\""
> -
> +    ''
> +      substituteInPlace pyproject.toml \
> +        --replace-fail "dynamic = [\"version\"]" "version = \"${finalAttrs.version}\""

This has nothing to do with dependency versions.
It's how the package infers its own version (based on git IIRC). This patch hardcodes the version.
