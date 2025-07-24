From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Thu, 24 Jul 2025 11:35:47 +0000
Message-ID: <427905.rc2228261074@nixpkgs.nixlore.dev>
In-Reply-To: <427905.rc2228011513@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev> <427905.rc2228011513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#discussion_r2228261074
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

Just checked the *CONTRIBUTING.md* and there doesn't seem to be any specific guidance on that other than not referencing *open* PRs (for obvious reasons).
Personally I prefer linking to the actual PR so it's easier to figure out where stuff came from, and since the PR is merged it can't change or be reopened AFAIK, but I'm fully okay changing this.

I'll have to clean up this PR before undrafting anyway, so I'll get back to that later (just pushed the revert in here to have a canonical branch to test against).
