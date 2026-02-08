From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: apply fix for CVE-2026-25636
Date: Sun, 08 Feb 2026 21:57:43 +0000
Message-ID: <488503.rc2779920144@nixpkgs.nixlore.dev>
In-Reply-To: <488503.patch.27061c4fcb7e@nixpkgs.nixlore.dev>
References: <488503@nixpkgs.nixlore.dev> <488503.patch.27061c4fcb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488503#discussion_r2779920144
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -61,6 +61,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # Fixed upstream in 9.1.0.
> +      #
> +      # Both patches appear to be needed to fix the CVE.
> +      (fetchpatch {
> +        name = "CVE-2026-25636.1.patch";
> +        url = "https://github.com/kovidgoyal/calibre/commit/267bfd34020a4f297c2de9cc0cde50ebe5d024d4.patch";
> +        hash = "sha256-5CKlJG0e0v/VXiIeAqiByThRgMs+gwRdgOzPHupB8A8=";
> +      })

This first patch was not listed in https://github.com/NixOS/nixpkgs/issues/488052 but:

1. It's required for the second patch to apply.
2. It looks like a failed first attempt to fix the CVE.
