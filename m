From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:54:29 +0000
Message-ID: <494583.rc3040321757@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040321757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,402 @@
> [...]
> +  # Mallocs
> +  gperftools ? null,
> +  jemalloc ? null,
> +
> +  # Crypto Dependencies
> +  cryptopp ? null,
> +  nspr ? null,
> +  nss ? null,

```suggestion
  # Optional Dependencies
  curl,
  expat,
  fuse,
  libatomic_ops,
  libedit,
  libs3,
  yasm,

  # Mallocs
  gperftools,
  jemalloc,

  # Crypto Dependencies
  cryptopp,
  nspr,
  nss,
```
? null is an anti pattern, we should not cargo cult that further.
Those are never none existing. Either they throw or are null but not undefined.
