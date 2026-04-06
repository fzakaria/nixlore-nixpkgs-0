From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 20:00:01 +0000
Message-ID: <494583.rc3041406354@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3040336376@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3040336376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3041406354
X-GitHub-Login: benaryorg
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

As [described in the later comment](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4193993852) this does not actually work.
Neither using this (which uses type *string*) nor using `lib.cmakeOptionType` with *path* or *filepath* seem to work.

They succeed in setting the parameter, however CMake then fails to install files in the *installPhase*.
