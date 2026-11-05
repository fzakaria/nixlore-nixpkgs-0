From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:45:28 +0000
Message-ID: <583190.rc4486445646@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486098121@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486098121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486445646
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +# Deprecated options gating checks
> +assert lib.assertMsg (
> +  !withOpenDdl || (magnum.passthru.magnumBuildDeprecated)
> +) "magnum-plugins: withOpenDdl requires magnum to be built with MAGNUM_BUILD_DEPRECATED enabled.";
> +
> +assert lib.assertMsg (!withCgltfImporter || (magnum.passthru.magnumBuildDeprecated))
> +  "magnum-plugins: withCgltfImporter requires magnum to be built with magnumBuildDeprecated = true (MAGNUM_BUILD_DEPRECATED=ON) enabled.";

Thanks for the confirmation, i'll drop them then!
