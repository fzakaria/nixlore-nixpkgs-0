From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: fix sysinfo redefinition with musl
Date: Sat, 23 Aug 2025 18:05:14 +0000
Message-ID: <436237.rc2296246559@nixpkgs.nixlore.dev>
In-Reply-To: <436237.rc2296244267@nixpkgs.nixlore.dev>
References: <436237@nixpkgs.nixlore.dev> <436237.rc2296244267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436237#discussion_r2296246559
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -24,6 +25,15 @@ stdenv.mkDerivation rec {
>      hash = "sha256-igjjwirg3O5mC3DzGCAO9OgrH2drnE/gV6NH7ZLNnFE=";
>    };
>  
> +  patches = [
> +    # Fix redefinition when using linux/netlink.h from libbpf with musl
> +    # https://github.com/libbpf/libbpf/pull/919
> +    (fetchpatch {
> +      url = "https://github.com/yuyuyureka/libbpf/commit/448f3f2e2065a5ef20010133dae58c5311ecc538.patch";

I believe the pkgs/README.md calls out using a url like https://github.com/libbpf/libbpf/pull/919.patch, as this can indeed change over time, but not when I have referenced one specific commit.
