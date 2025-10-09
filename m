From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix test failure with PIE
Date: Thu, 09 Oct 2025 13:39:10 +0000
Message-ID: <449551.rc2416836756@nixpkgs.nixlore.dev>
In-Reply-To: <449551.patch.f9627d40ad5f@nixpkgs.nixlore.dev>
References: <449551@nixpkgs.nixlore.dev> <449551.patch.f9627d40ad5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449551#discussion_r2416836756
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltrace/package.nix b/pkgs/by-name/lt/ltrace/package.nix
> @@ -48,6 +49,12 @@ stdenv.mkDerivation {
> [...]
>      # https://gitlab.com/cespedes/ltrace/-/merge_requests/15
>      ./sysdeps-x86.patch
> +    # print-instruction-pointer.exp doesn't expect ASLR
> +    (fetchpatch {
> +      name = "ltrace-0.7.3-print-test-pie.patch";
> +      url = "https://raw.githubusercontent.com/gentoo/gentoo/refs/heads/master/dev-debug/ltrace/files/ltrace-0.7.3-print-test-pie.patch";
> +      hash = "sha256-rUafTv13a4vS/yNIVRMbm5zwWTVTqMmFgmnS/XtPfdE=";
> +    })

We should pin a specific commit here to avoid breakage when something changes in the Gentoo repository.  Also, `fetchurl` is sufficient for this patch.
```suggestion
    (fetchurl {
      url = "https://github.com/gentoo/gentoo/raw/a2eb7e103ec985ff90f59e722e0a8a43373972a2/dev-debug/ltrace/files/ltrace-0.7.3-print-test-pie.patch";
      hash = "sha256-QRsUoN3WLzfiY5GDPwVYXtJPFMJt6rcc6eE96SAtI6Q=";
    })
```
