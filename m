From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 26 Oct 2025 17:21:14 +0000
Message-ID: <455889.rc2463929443@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2463929443
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ceph"; # note this is a fork, not the upstream `facebook`
> +    repo = finalAttrs.pname;
> +    # Version pinned by Ceph `src/rocksdb` submodule, last update from:
> +    #     https://github.com/ceph/ceph/tree/v19.2.3/src
> +    rev = "9fa4990159853479a222244574ca41202e4c95c1";
> +    sha256 = "sha256-g0CCiWHG/jjn/fumHGXp88PjOGuRjrKC3ETCy6ffWvQ=";

Hmm I'm getting a mismatch on this hash when building:

```
         specified: sha256-g0CCiWHG/jjn/fumHGXp88PjOGuRjrKC3ETCy6ffWvQ=
            got:    sha256-JJXtN8mk8fRsGzyimw4e7tN2/c1RJ4Ei6YioVIMhvl0=
```
