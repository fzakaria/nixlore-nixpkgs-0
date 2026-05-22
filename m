From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Fri, 22 May 2026 20:42:27 +0000
Message-ID: <519925.rc3291118697@nixpkgs.nixlore.dev>
In-Reply-To: <519925.patch.45c99f4fc258@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev> <519925.patch.45c99f4fc258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#discussion_r3291118697
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -90,12 +90,13 @@ buildPythonPackage (finalAttrs: {
>          --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass' \
>          --replace-fail "curr_version.group(1) != version" "False"
>      ''
> -    # Use our `cmakeFlags` instead and avoid downloading dependencies
> +    # Use our `cmakeFlags` instead and avoid downloading dependencies.
>      + ''
> +      sed -i "1s;^;import nix_drv_env;" setup.py

@GaetanLepage how about instead of adding a new python package ( nix-drv-env ) either just substituteInPlace ?

```
substituteInPlace setup.py \
            --replace-fail \
              "cmake_args.extend(thirdparty_cmake_args)" \
              "import json, os; cmake_args.extend(thirdparty_cmake_args + (json.load(open(os.environ['NIX_ATTRS_JSON_FILE'])).get('cmakeFlags', [])
```

if this becomes repetative we could add a bash hook to buildPythonPackage ?
