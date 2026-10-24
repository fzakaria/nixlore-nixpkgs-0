From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Sat, 24 Oct 2026 17:09:45 +0000
Message-ID: <576186.rc4367845599@nixpkgs.nixlore.dev>
In-Reply-To: <576186.rc4366925496@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev> <576186.rc4366925496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#discussion_r4367845599
X-GitHub-Login: svistoi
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

I put up the init package https://github.com/NixOS/nixpkgs/pull/578385, i'll update this PR if merged.
