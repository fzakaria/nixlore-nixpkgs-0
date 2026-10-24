From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scipp: pin pybind11 dependency
Date: Sat, 24 Oct 2026 18:08:38 +0000
Message-ID: <576369.rc4368009577@nixpkgs.nixlore.dev>
In-Reply-To: <576369.patch.9bba07bc4c8d@nixpkgs.nixlore.dev>
References: <576369@nixpkgs.nixlore.dev> <576369.patch.9bba07bc4c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576369#discussion_r4368009577
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
> @@ -37,15 +36,25 @@
> [...]
> +let
> +  # https://github.com/scipp/scipp/blob/v26.9.0/pyproject.toml#L7-L10
> +  pybind11' = pybind11.overridePythonAttrs (old: {
> +    version = "3.0.4";
> +    src = old.src.override {
> +      hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
> +    };
> +  });

https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2026-10-24T11%3A03%3A01Z#overrideattrs-and-overridepythonattrs
