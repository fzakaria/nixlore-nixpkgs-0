From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Thu, 16 Jul 2026 02:24:37 +0000
Message-ID: <542348.rc3592197609@nixpkgs.nixlore.dev>
In-Reply-To: <542348.patch.55c33258c024@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev> <542348.patch.55c33258c024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#discussion_r3592197609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/arrow-cpp.nix b/pkgs/by-name/ce/ceph/arrow-cpp.nix
> @@ -0,0 +1,21 @@
> [...]
> +# There is no upstream Ceph fix available yet, so we vendor the last `arrow-cpp`
> +# version that still ships `arrow/util/span.h` (23.0.0) for use by Ceph only.
> +arrow-cpp.overrideAttrs (finalAttrs: {
> +  version = "23.0.0";
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "arrow";
> +    rev = "apache-arrow-${finalAttrs.version}";

```suggestion
    tag = "apache-arrow-${finalAttrs.version}";
```
