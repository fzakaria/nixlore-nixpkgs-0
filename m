From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.kicad-python: 0.5.0 -> 0.8.0
Date: Thu, 03 Sep 2026 14:40:11 +0000
Message-ID: <559403.rc3925657925@nixpkgs.nixlore.dev>
In-Reply-To: <559403.patch.584804fcf283@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev> <559403.patch.584804fcf283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403#discussion_r3925657925
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headerkit/default.nix b/pkgs/development/python-modules/headerkit/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "axiomantic";
> +    repo = "headerkit";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-M3OMnAgYC1WtC53fSGlSWjBW4UMAvlbuwPzh22QdCZ0=";
> +  };
> +
> +  postPatch = ''

This substitution does not add the packaged libclang dylib to headerkit’s Darwin search list, and it corrupts existing Xcode paths containing /usr/lib. Please inject ${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary} as an explicit candidate instead.
