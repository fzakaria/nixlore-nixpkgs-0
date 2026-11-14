From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: fix build with libarchive 3.8.10
Date: Sat, 14 Nov 2026 04:08:01 +0000
Message-ID: <586760.rc4571383095@nixpkgs.nixlore.dev>
In-Reply-To: <586760.patch.ccd8c0c70f70@nixpkgs.nixlore.dev>
References: <586760@nixpkgs.nixlore.dev> <586760.patch.ccd8c0c70f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586760#discussion_r4571383095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
> @@ -43,6 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-dz7fIBcVBBzGs9IWJ5stmyxJvtWXU2zTxJX/Tm+A6Zk=";
>    };
>  
> +  patches = [
> +    # libarchive 3.8.10 makes archive_write_close() fail after a failed write,
> +    # which made dwarfsextract call std::terminate(). https://github.com/mhx/dwarfs/pull/391
> +    (fetchpatch {
> +      url = "https://github.com/mhx/dwarfs/commit/0f5a7720f03dbb2e2fb12300272826fb458aac5f.patch?full_index=1";

```suggestion
      url = "https://github.com/mhx/dwarfs/commit/0f5a7720f03dbb2e2fb12300272826fb458aac5f.patch";
```
no need for that unless you use `fetchpatch2`
