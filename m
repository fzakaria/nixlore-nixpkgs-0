From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix test failure with PIE
Date: Thu, 09 Oct 2025 15:29:58 +0000
Message-ID: <449551.rc2417144072@nixpkgs.nixlore.dev>
In-Reply-To: <449551.rc2416836756@nixpkgs.nixlore.dev>
References: <449551@nixpkgs.nixlore.dev> <449551.rc2416836756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449551#discussion_r2417144072
X-GitHub-Login: LunNova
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

Thanks for catching that
