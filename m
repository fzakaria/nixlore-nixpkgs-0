From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lm-eval: 0.4.9.1 -> 0.4.9.2; python3Packages.mlx: 0.30.1 -> 0.30.3; python3Packages.mlx-lm: 0.30.2 -> 0.30.4
Date: Fri, 23 Jan 2026 08:38:43 +0000
Message-ID: <482847.rc2720227988@nixpkgs.nixlore.dev>
In-Reply-To: <482847.rc2719176941@nixpkgs.nixlore.dev>
References: <482847@nixpkgs.nixlore.dev> <482847.rc2719176941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482847#discussion_r2720227988
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -89,21 +89,25 @@ buildPythonPackage (finalAttrs: {
>        (lib.cmakeBool "USE_SYSTEM_FMT" true)
>        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
>        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
> +
> +      # Cmake cannot find nanobind-config.cmake by itself
> +      (lib.cmakeFeature "nanobind_DIR" "${nanobind}/${python.sitePackages}/nanobind/cmake")

Yes, this would work too... We would have to keep the `nanobind-src = fetchFromGitHub { ... } in sync with what they request.
Usually, we tend to prefer using the nixpkgs packages directly when possible.
I don't have a strong opinion on this one.
