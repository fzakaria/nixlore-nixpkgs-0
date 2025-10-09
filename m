From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skytemple, armips: fix compilation and remove indirectly vulnerable webkitgtk_4_0
Date: Thu, 09 Oct 2025 19:08:09 +0000
Message-ID: <449192.rc2417721132@nixpkgs.nixlore.dev>
In-Reply-To: <449192.patch.9561eb6ddf33@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev> <449192.patch.9561eb6ddf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192#discussion_r2417721132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
> @@ -28,7 +28,8 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core"
> +      --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core" \
> +      --replace-fail "pybind11>=2.13.6, < 2.14" "pybind11"

```suggestion
      --replace-fail "pybind11>=2.13.6, < 2.14" "pybind11" \
      --replace-fail "scikit-build-core>=0.10.7, < 0.11" "scikit-build-core"
```
gives a smaller diff
