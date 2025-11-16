From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 16 Nov 2025 03:33:08 +0000
Message-ID: <455889.rc2531100765@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2531100765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    changelog = "https://github.com/facebook/rocksdb/raw/v${version}/HISTORY.md";
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [
> +      adev
> +      djds
> +      magenbluten
> +    ];

```suggestion
    maintainers = with maintainers; [
      adev
      djds
    ];
```
See 3a114bc9d1dde118abfaa22f4df1ea15e46312cd.
But I would just do
```suggestion
    inherit (ceph.meta) maintainers;
```
