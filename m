From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Mon, 01 Jun 2026 15:48:30 +0000
Message-ID: <519925.rc3335418703@nixpkgs.nixlore.dev>
In-Reply-To: <519925.patch.45c99f4fc258@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev> <519925.patch.45c99f4fc258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#discussion_r3335418703
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -99,6 +99,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Hardcode the CC path so Triton's runtime JIT compilation doesn't break
> +    # in environments without a compiler in PATH.
> +    + ''
> +      substituteInPlace python/triton/runtime/build.py \
> +        --replace-fail \
> +          'cc = os.environ.get("CC")' \
> +          'cc = os.environ.get("CC", "${
> +            lib.getExe' (if cudaSupport then cudaPackages.backendStdenv.cc else stdenv.cc) "cc"

https://github.com/NixOS/nixpkgs/pull/526003#issuecomment-4594196680
