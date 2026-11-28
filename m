From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcc: fix CVE-2026-116734
Date: Sat, 28 Nov 2026 18:56:40 +0000
Message-ID: <591898.rc4728393358@nixpkgs.nixlore.dev>
In-Reply-To: <591898.patch.400cd713d32b@nixpkgs.nixlore.dev>
References: <591898@nixpkgs.nixlore.dev> <591898.patch.400cd713d32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591898#discussion_r4728393358
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatcc/package.nix b/pkgs/by-name/fl/flatcc/package.nix
> @@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # CVE-2026-116734: the overflow guard in check_header was dead code.
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2026-116734.patch";
> +      url = "https://github.com/dvidelabs/flatcc/commit/0df9c097a19badc8bd22d93af8fd47bd291e5d9f.patch";
> +      excludes = [ "CHANGELOG.md" ];
> +      hash = "sha256-xSKzWtcgmIl91IQ78Q8diIYAzvxrh3/AhELC5hgjxHA=";

```suggestion
      url = "https://github.com/dvidelabs/flatcc/commit/0df9c097a19badc8bd22d93af8fd47bd291e5d9f.patch?full_index=1";
      excludes = [ "CHANGELOG.md" ];
      hash = "sha256-xSKzWtcgmIl91IQ78Q8diIYAzvxrh3/AhELC5hgjxHA=";
```

In case the index length changes.
