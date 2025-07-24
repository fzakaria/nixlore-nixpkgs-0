From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Thu, 24 Jul 2025 09:41:43 +0000
Message-ID: <427905.rc2228011513@nixpkgs.nixlore.dev>
In-Reply-To: <427905.patch.b727207a9737@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev> <427905.patch.b727207a9737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#discussion_r2228011513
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

Probably better to set this to `https://github.com/apache/arrow/compare/a3a0c16a823387537243d513ba89d853d9b5eed6~..de11a52b9f57c89f02fabcf65ec80d0fe4d54562.patch` than the PR number. Seems to have the same `hash`, so should not change the eval.
