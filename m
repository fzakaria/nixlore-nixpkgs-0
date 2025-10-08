From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Wed, 08 Oct 2025 14:22:02 +0000
Message-ID: <435899.rc2414041208@nixpkgs.nixlore.dev>
In-Reply-To: <435899.patch.633c317b1305@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev> <435899.patch.633c317b1305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#discussion_r2414041208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -87,9 +90,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeBool "FETCH_PYTHON_DEPS" false)
>      (lib.cmakeBool "USE_GLPK" true)
> -    (lib.cmakeBool "USE_SCIP" false)
> +    (lib.cmakeBool "USE_SCIP" withScip)
>      (lib.cmakeFeature "Python3_EXECUTABLE" "${python3.pythonOnBuildForHost.interpreter}")
>    ]
> +  # scip code parts require setting this unfortunately…
> +  ++ lib.optional withScip (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=format-security")

```suggestion
  ++ lib.optionals withScip [
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=format-security")
  ]
```
Nit: it is preferred to avoid `lib.optional`.
