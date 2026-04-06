From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:58:00 +0000
Message-ID: <494583.rc3040336376@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040336376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,402 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_DATADIR=${placeholder "lib"}/lib"
> +
> +    "-DWITH_CEPHFS_SHELL:BOOL=ON"
> +    "-DWITH_SYSTEMD:BOOL=${if withSystemd then "ON" else "OFF"}"
> +    "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"

```suggestion
    (lib.cmakeFeature "SYSTEMD_SYSTEM_UNIT_DIR" "${placeholder "out"}/lib/systemd/system")
```
