From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Thu, 25 Jun 2026 09:14:48 +0000
Message-ID: <534656.rc3473217496@nixpkgs.nixlore.dev>
In-Reply-To: <534656.rc3470186146@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.rc3470186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3473217496
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -99,6 +106,13 @@ stdenv.mkDerivation (finalAttrs: {
>        excludes = [ "networking/httpd_ratelimit_cgi.c" ]; # New since release.
>        hash = "sha256-Msm9sDZrVx7ofunnvnTS73SPKUUpR3Tv5xZ/wBd+rts=";
>      })
> +    # tar: only strip unsafe components from hardlinks, not symlinks
> +    # fix issue introduced by the previous patch (CVE-2026-26157_CVE-2026-26158.patch)
> +    (fetchpatch {
> +      name = "CVE-2026-26157_CVE-2026-26158-2.patch";
> +      url = "https://github.com/vda-linux/busybox_mirror/commit/599f5dd8fac390c18b79cba4c14c334957605dae.patch";

Yes, it's unfortunate that git.busybox.net is not working as expected. I included the mirror advertised on the [project web page](https://busybox.net/source.html).
