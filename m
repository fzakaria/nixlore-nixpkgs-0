From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lm-eval: 0.4.9.1 -> 0.4.9.2; python3Packages.mlx: 0.30.1 -> 0.30.3; python3Packages.mlx-lm: 0.30.2 -> 0.30.4
Date: Fri, 23 Jan 2026 00:47:15 +0000
Message-ID: <482847.rc2719176941@nixpkgs.nixlore.dev>
In-Reply-To: <482847.patch.d8013cc09f03@nixpkgs.nixlore.dev>
References: <482847@nixpkgs.nixlore.dev> <482847.patch.d8013cc09f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482847#discussion_r2719176941
X-GitHub-Login: booxter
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

(Observation, No change required)

...Alternatively, we could use `FETCHCONTENT_SOURCE_DIR_NANOBIND` like it's done for other dependencies above and avoid a vendored patch. I guess the drawback is that `FETCHCONTENT_` makes us build `nanobind` again? (I am on the fence, but wonder if we then should do the same for `nlohmann_json` above.)
