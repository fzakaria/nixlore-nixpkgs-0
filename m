From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 08 Nov 2025 17:06:42 +0000
Message-ID: <446679.rc2507020116@nixpkgs.nixlore.dev>
In-Reply-To: <446679.patch.33f04ffa8457@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev> <446679.patch.33f04ffa8457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679#discussion_r2507020116
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -12,24 +12,27 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> -  version = "0.6.2";
> +let
> +  rev = "4bf942dba5e73c2778ef797b6b8dd6b0239aca9a";
> +in
> +stdenv.mkDerivation {
> +  version = "source-${builtins.substring 0 7 rev}";

No. Please reread https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning. This should be `<last release>-unstable-<commit date of our rev>`.
Then the proper way to do this is inline the `rev` into the source fetcher.

`let ... in` wouldn't be the right way to do this anyways, we'd want the `finalAttrs` pattern for that if you need to reuse attributes. But you shouldn't set the version to git hashes.
