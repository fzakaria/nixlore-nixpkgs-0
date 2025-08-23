From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: fix sysinfo redefinition with musl
Date: Sat, 23 Aug 2025 18:01:52 +0000
Message-ID: <436237.rc2296245797@nixpkgs.nixlore.dev>
In-Reply-To: <436237.rc2296244267@nixpkgs.nixlore.dev>
References: <436237@nixpkgs.nixlore.dev> <436237.rc2296244267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436237#discussion_r2296245797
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

I don't quite understand. This url refers to the current revision (commit). The contents under this url will not change. They might disappear if I delete/force-push the branch _AND_ the commit is garbage-collected (which happens very rarely, in fact I have _never_ seen github garbage-collect an unreferenced commit).

I can of course apply the original commit from Linux with includes = ..., but this does not have the same intent (cherry-picking the PR to libbpf).
