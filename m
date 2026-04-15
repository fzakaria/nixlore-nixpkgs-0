From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 15 Apr 2026 11:14:05 +0000
Message-ID: <474702.rc3086010455@nixpkgs.nixlore.dev>
In-Reply-To: <474702.rc3085306556@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev> <474702.rc3085306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#discussion_r3086010455
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.3";
> +  src = fetchurl {
> +    name = "ppx_mikmatch-${finalAttrs.version}.tar.gz";
> +    url = "https://codeload.github.com/ahrefs/ppx_mikmatch/tar.gz/refs/tags/${finalAttrs.version}";
> +    hash = "sha256-i97gSyutefbJbDZv/yjaeHfV1CU6j3RSaQ1oPjiz8hg=";
> +  };
> +
> +  minimalOCamlVersion = "4.10";

My line of thinking as was to check in `ppx_mikmatch` for `if lib.versionAtLeast ppxlib.version "0.36"` and fallback to `ppx_mikmatch` version 1.0 otherwise.

But that's perhaps not desirable anyways.

So let's stick to the simpler solution.
