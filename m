From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcss: fix CVE-2026-116740
Date: Mon, 02 Nov 2026 23:30:45 +0000
Message-ID: <582411.rc4449041041@nixpkgs.nixlore.dev>
In-Reply-To: <582411.patch.83350f457693@nixpkgs.nixlore.dev>
References: <582411@nixpkgs.nixlore.dev> <582411.patch.83350f457693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582411#discussion_r4449041041
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcss/package.nix b/pkgs/by-name/li/libcss/package.nix
> @@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    # CVE-2026-116740: NULL pointer dereference in media query parser
> +    # remove on next release
> +    (fetchpatch {
> +      name = "fix-null-pointer-dereference.patch";

```suggestion
      name = "CVE-2026-116740.patch";
```
nit: (not really enforced) convention is to label patch names after CVEs if they fix a CVE
