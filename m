From: "mveril" <mveril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyscf: support aarch64-linux
Date: Sun, 23 Aug 2026 16:26:25 +0000
Message-ID: <553667.rc3839001944@nixpkgs.nixlore.dev>
In-Reply-To: <553667.rc3837283692@nixpkgs.nixlore.dev>
References: <553667@nixpkgs.nixlore.dev> <553667.rc3837283692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667#discussion_r3839001944
X-GitHub-Login: mveril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -124,14 +125,20 @@ buildPythonPackage (finalAttrs: {
> [...]
>      "pyscf/nac/test/test_sacasscf.py"
>      "pyscf/grad/test/test_casscf.py"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    # XCFun produces different numerical results on aarch64-linux.
> +    "test_xcfun_gga_deriv3"
> +    "test_vs_libxc_rks"
> +    "test_vs_libxc_uks"

Fixed but I don't sure disabling it is the good aproach in fact. Maybe it's just hide the issue with native dependencies
