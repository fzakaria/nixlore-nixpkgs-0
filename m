From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: patch CMakeLists.txt so that the AF_XDP plugin builds
Date: Fri, 12 Sep 2025 14:00:45 +0000
Message-ID: <442342.rc2344354946@nixpkgs.nixlore.dev>
In-Reply-To: <442342.rc2344253768@nixpkgs.nixlore.dev>
References: <442342@nixpkgs.nixlore.dev> <442342.rc2344253768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442342#discussion_r2344354946
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -116,7 +111,13 @@ stdenv.mkDerivation rec {
>      # af_xdp plugin
>      libelf
>      libbpf
> -    xdp-tools'
> +    xdp-tools
> +    zlib

Zlib is necessary for the af_xdp plugin, it's in the cmakelists. It still compiles because dpdk is included by default and also adds zlib.
