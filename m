From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:58:26 +0000
Message-ID: <494583.rc3040337914@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040337914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,402 @@
> [...]
> +    # This causes issues when it tries to fetch the repository on aarch64.
> +    # We disable this by default on all platforms, with future PRs adding proper with<Pkg> flags.
> +    "-DWITH_UADK:BOOL=OFF"
> +
> +    # TODO breaks with sandbox, tries to download stuff with npm
> +    "-DWITH_MGR_DASHBOARD_FRONTEND:BOOL=OFF"
> +    # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
> +    "-DWITH_XFS=${if optLibxfs != null then "ON" else "OFF"}"

```suggestion
    (lib.cmakeBool "WITH_XFS" optLibxfs != null)
```
