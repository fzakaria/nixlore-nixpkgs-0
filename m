From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 08 Apr 2026 12:13:04 +0000
Message-ID: <494583.rc3051221328@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3051221328
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.ceph.com/tarballs/ceph-${final.version}.tar.gz";
> +    hash = "sha256-jeBk1pgx7zJzOVOfIzx47IJ/o1HEDO2amRbwtBdMZoU=";
> +  };
> +
> +  patches = [
> +    # required to be able to compile s3select against nixpkgs' arrow-cpp
> +    # See: https://github.com/ceph/s3select/pull/169

Still needed in Ceph `v20.2.1`:

https://github.com/ceph/ceph/tree/v20.2.1/src has https://github.com/ceph/s3select/tree/0a0f6d439441f5b121ed1052dac54542e4f1d89b with last commit from 2 years ago.
