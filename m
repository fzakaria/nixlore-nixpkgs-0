From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Thu, 24 Jul 2025 17:33:27 +0000
Message-ID: <427905.rc2229139022@nixpkgs.nixlore.dev>
In-Reply-To: <427905.rc2228011513@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev> <427905.rc2228011513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#discussion_r2229139022
X-GitHub-Login: nh2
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

@benaryorg I also think either is OK, it really is a nitpick; the nice thing about the commit based URL is that it allows to figure out what's in it even if the upstream does weird things such as reopening the PR and force-pushing the branch (not sure why somebody would want to do that htough), or deleting the whole repo (thus making it slightly less dependentent on info stored only on Github).
