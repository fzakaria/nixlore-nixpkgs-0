From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: reduce runtime closures of CUDA packages
Date: Wed, 04 Nov 2026 17:34:32 +0000
Message-ID: <573995.rc4471010685@nixpkgs.nixlore.dev>
In-Reply-To: <573995.patch.7fa14a1410b7@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev> <573995.patch.7fa14a1410b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995#discussion_r4471010685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
> @@ -80,6 +81,16 @@ buildPythonPackage {
> [...]
> +    for lib in "$out/${python.sitePackages}"/onnxruntime/capi/libonnxruntime*; do
> +      native="${lib.getLib onnxruntime}/lib/$(basename "$lib")"
> +      if [[ -f $native ]]; then
> +        ln -sf "$native" "$lib"
> +      fi
> +    done
> +  '';
> +

Which I would guess is this change
