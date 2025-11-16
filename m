From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 16 Nov 2025 03:38:26 +0000
Message-ID: <455889.rc2531116697@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2531116697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -418,13 +333,25 @@ stdenv.mkDerivation {
> [...]
> +
> +    # Remove once Ceph supports arrow-cpp >= 20, see:
> +    # * https://tracker.ceph.com/issues/71269
> +    # * https://github.com/NixOS/nixpkgs/issues/406306
> +    # Patch from: https://github.com/ceph/s3select/pull/169
> +    (fetchpatch2 {
> +      name = "ceph-s3select-arrow-20-compat.patch";
> +      url = "https://github.com/ceph/s3select/commit/58fe02f8c93cd7f4102b435ee7233aa555c7c305.patch";

```suggestion
      url = "https://github.com/ceph/s3select/commit/58fe02f8c93cd7f4102b435ee7233aa555c7c305.patch?full_index=1";
```
or use `fetchpatch`
