From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Sat, 25 Jul 2026 16:16:17 +0000
Message-ID: <542348.rc3650510115@nixpkgs.nixlore.dev>
In-Reply-To: <542348.rc3592199117@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev> <542348.rc3592199117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#discussion_r3650510115
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/arrow-cpp.nix b/pkgs/by-name/ce/ceph/arrow-cpp.nix
> @@ -0,0 +1,21 @@
> [...]
> +# Ceph's `s3select` code (`src/s3select`) includes `arrow/util/span.h`, which
> +# `arrow-cpp` removed in version 24.0.0 in favour of `std::span`:
> +#     https://github.com/apache/arrow/pull/49492
> +# This broke the Ceph build once nixpkgs' `arrow-cpp` was bumped to 24.0.0:
> +#     https://github.com/NixOS/nixpkgs/issues/542206
> +# There is no upstream Ceph fix available yet, so we vendor the last `arrow-cpp`
> +# version that still ships `arrow/util/span.h` (23.0.0) for use by Ceph only.
> +arrow-cpp.overrideAttrs (finalAttrs: {

I asked how to best do such things concretely in https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-5079218224.
