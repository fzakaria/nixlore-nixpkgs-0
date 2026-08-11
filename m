From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 15:25:05 +0000
Message-ID: <551032.rc3759299853@nixpkgs.nixlore.dev>
In-Reply-To: <551032.patch.8b1d9199ece3@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev> <551032.patch.8b1d9199ece3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#discussion_r3759299853
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
> @@ -66,53 +112,96 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  preCheck = ''
> +    rm -rf deepspeed
> +  ''
> +  # Tests JIT-compile CPU ops, and the op builder pairs the ISA it detects (`-D__AVX512__`) with
> +  # `-march=native`, which the cc wrapper strips. Let it through, otherwise the intrinsics fail to
> +  # compile: "inlining failed in call to 'always_inline'".
> +  + ''
> +    export NIX_ENFORCE_NO_NATIVE=0

`preCheck` executes after the build, right? So setting it here doesn't yield a store path with code specialized for the host, correct?
