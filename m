From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: 0.8.1 -> 0.9.1, add passthru.tests
Date: Sat, 24 Jan 2026 20:45:08 +0000
Message-ID: <479977.rc2724597597@nixpkgs.nixlore.dev>
In-Reply-To: <479977.patch.0783aa8bade9@nixpkgs.nixlore.dev>
References: <479977@nixpkgs.nixlore.dev> <479977.patch.0783aa8bade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479977#discussion_r2724597597
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immer/package.nix b/pkgs/by-name/im/immer/package.nix
> @@ -1,44 +1,64 @@
> [...]
> +      repo = "immer";
> +      tag = "v${finalAttrs.version}";
> +      hash = "sha256-Qrr5mDbPF9cbLi9T2IVAKPN3CkTxffoivvqGNGLdkxE=";
> +    };
> +
> +    nativeBuildInputs = [ cmake ];
> +
> +    cmakeFlags = [ (lib.cmakeBool "immer_BUILD_TESTS" finalAttrs.doCheck) ];

```suggestion
    cmakeFlags = [ (lib.cmakeBool "immer_BUILD_TESTS" finalAttrs.finalPackage.doCheck) ];
```

* https://github.com/NixOS/nixpkgs/issues/272978
