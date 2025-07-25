From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Fri, 25 Jul 2025 13:10:58 +0000
Message-ID: <427905.rc2231048755@nixpkgs.nixlore.dev>
In-Reply-To: <427905.rc2228011513@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev> <427905.rc2228011513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#discussion_r2231048755
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix b/pkgs/tools/filesystems/ceph/arrow-cpp-19.nix
> @@ -101,6 +99,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.src.name}/cpp";
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "protobuf-30-compat.patch";
> +      url = "https://github.com/apache/arrow/pull/46136.patch";

Just double checked; it is not possible to reopen a PR (I mean, wouldn't make sense really, and it would conflict with the `pull/*/{merge,head}` refs), and for now I'll just assume that nobody is going to delete the arrow repo.
In theory anyone who's mirrored the repo (read: `git clone --mirror` or such) will be able to get the `pull/46136/merge` ref at any time.

I'll resolve this for now.

(checking whether or not that was possible was largely to satisfy my curiousity anyway)
