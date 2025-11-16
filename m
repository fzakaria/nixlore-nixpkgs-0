From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 16 Nov 2025 03:37:13 +0000
Message-ID: <455889.rc2531112389@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2531112389
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    rev = "9fa4990159853479a222244574ca41202e4c95c1";
> +    sha256 = "sha256-JJXtN8mk8fRsGzyimw4e7tN2/c1RJ4Ei6YioVIMhvl0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = lib.optional (
> +    lib.versionAtLeast finalAttrs.version "6.29.3" && enableLiburing
> +  ) ./patches/fix-findliburing.patch;

```suggestion
  patches = [
    ./patches/fix-findliburing.patch;
  ];
```
