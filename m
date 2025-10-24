From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 12:21:22 +0000
Message-ID: <455186.rc2460164715@nixpkgs.nixlore.dev>
In-Reply-To: <455186.patch.1bbcb16d61c7@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev> <455186.patch.1bbcb16d61c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#discussion_r2460164715
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -0,0 +1,626 @@
> [...]
> +
> +  version = "19.2.3";
> +  src = fetchurl {
> +    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
> +    hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
> +  };
> +in
> +stdenv.mkDerivation rec {

I think this `rec` can now be removed, it evals to the same `.drv`.
