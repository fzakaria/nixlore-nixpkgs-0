From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 18:48:00 +0000
Message-ID: <436500.rc2296767108@nixpkgs.nixlore.dev>
In-Reply-To: <436500.patch.c74e5ffb6526@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev> <436500.patch.c74e5ffb6526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#discussion_r2296767108
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -81,6 +80,12 @@ buildPythonPackage rec {
> [...]
>          --replace-fail "include(\''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)" ""\
>          --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
> +    ''
> +    # Don't use FHS path for ROCm LLD
> +    # Remove this after `[AMD] Use lld library API #7548` makes it into a release
> +    + ''
> +      substituteInPlace third_party/amd/backend/compiler.py \
> +        --replace-fail '"/opt/rocm/llvm/bin/ld.lld"' "os.environ['ROCM_PATH']"' + "/llvm/bin/ld.lld"'

Finding lld for ROCm linking was broken before in `nixpkgs#pkgsRocm.python3Packages.triton`

It'd be more robust to have this additionally try relative to `hipconfig --path`/llvm if it exists but not sure it's worth it, and it should be [fixed upstream](https://github.com/triton-lang/triton/pull/7548) in the next release by depending on linking lld from triton-llvm instead of shelling out.
