From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Sat, 24 Oct 2026 15:03:34 +0000
Message-ID: <576186.rc4367510300@nixpkgs.nixlore.dev>
In-Reply-To: <576186.rc4366925496@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev> <576186.rc4366925496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#discussion_r4367510300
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

Thank you, I haven't gone through that workflow before.  Updated in [7281423](https://github.com/NixOS/nixpkgs/pull/576186/commits/728142399bba55e26a27b056b5968fc1d1ec40c4)
