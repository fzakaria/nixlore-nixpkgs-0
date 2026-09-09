From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.sameduck: init at 0-unstable-2026-04-20
Date: Wed, 09 Sep 2026 09:20:59 +0000
Message-ID: <537226.rc3966708601@nixpkgs.nixlore.dev>
In-Reply-To: <537226.patch.3dcd84250833@nixpkgs.nixlore.dev>
References: <537226@nixpkgs.nixlore.dev> <537226.patch.3dcd84250833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537226#discussion_r3966708601
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/sameduck.nix b/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
> @@ -0,0 +1,36 @@
> [...]
> +  makeFlags = [ "CORE_DIR=." ];
> +
> +  extraNativeBuildInputs = [ gitMinimal ];
> +
> +  postPatch = ''
> +    substituteInPlace libretro/Makefile \
> +      --replace-fail 'include Makefile.common' 'include libretro/Makefile.common' \
> +      --replace-fail 'MKDIR := $(shell which mkdir)' 'MKDIR := mkdir'

Why not add `which` to `extraNativeBuildInputs` instead?
