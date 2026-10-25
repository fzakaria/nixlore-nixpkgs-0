From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scipp: pin pybind11 dependency
Date: Sun, 25 Oct 2026 11:08:58 +0000
Message-ID: <576369.rc4370617268@nixpkgs.nixlore.dev>
In-Reply-To: <576369.rc4368009577@nixpkgs.nixlore.dev>
References: <576369@nixpkgs.nixlore.dev> <576369.rc4368009577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576369#discussion_r4370617268
X-GitHub-Login: doronbehar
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

Thanks for the info :), discussed in https://github.com/NixOS/nixpkgs/pull/578385 (good to know I wasn't the only one).
