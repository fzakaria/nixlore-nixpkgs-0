From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.awkward: 2.8.5 -> 2.8.9
Date: Fri, 01 Aug 2025 19:16:14 +0000
Message-ID: <429815.rc2248705615@nixpkgs.nixlore.dev>
In-Reply-To: <429815.rc2246771799@nixpkgs.nixlore.dev>
References: <429815@nixpkgs.nixlore.dev> <429815.rc2246771799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429815#discussion_r2248705615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
> @@ -2,28 +2,65 @@
> [...]
> -  pybind11,
>    scikit-build-core,
> +  tomlkit,
>    numpy,
>  }:
>  
> +let
> +  pybind11_3 = pybind11.overridePythonAttrs (old: rec {

I'm still hesitating between adding `python3Packages.pybind11_3` and keeping the override inline in `awkward-cpp`.
