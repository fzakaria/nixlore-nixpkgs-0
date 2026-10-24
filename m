From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Sat, 24 Oct 2026 11:03:01 +0000
Message-ID: <576186.rc4366925496@nixpkgs.nixlore.dev>
In-Reply-To: <576186.patch.969a35eb7382@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev> <576186.patch.969a35eb7382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#discussion_r4366925496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -36,6 +36,19 @@ let
> [...]
> +  pybind11 = python3Packages.pybind11.overridePythonAttrs (oldAttrs: rec {
> +    version = "3.0.4";
> +
> +    src = oldAttrs.src.override {
> +      tag = "v${version}";
> +      hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
> +    };
> +  });

https://github.com/NixOS/nixpkgs/tree/master/pkgs#overrideattrs-and-overridepythonattrs

Instead, create `python3Packages.pybind11_3_0` (`pkgs/development/python-modules/pybind11/3_0.nix`) and reference that at build time.
