From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: fix tar and ZIP symlink issues
Date: Mon, 26 Oct 2026 18:59:29 +0000
Message-ID: <579344.rc4381280185@nixpkgs.nixlore.dev>
In-Reply-To: <579344.patch.e14603d0076b@nixpkgs.nixlore.dev>
References: <579344@nixpkgs.nixlore.dev> <579344.patch.e14603d0076b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579344#discussion_r4381280185
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniserve/package.nix b/pkgs/by-name/mi/miniserve/package.nix
> @@ -25,6 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # Also fix information leakage via symlinks in ZIP archives (#1568).
> +  # https://github.com/svenstaro/miniserve/pull/1573
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/svenstaro/miniserve/pull/1573.patch";
> +      hash = "sha256-gRrYpVyWb8PWGxKEPcdw+PyZ3A/WJgiuC9NGUrIXb5A=";
> +    })
> +  ];

since this patch is not merged, this patch needs to be vendored or else it will break as soon as someone pushes the PR
