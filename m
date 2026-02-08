From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Sun, 08 Feb 2026 22:38:24 +0000
Message-ID: <488494.rc2779975325@nixpkgs.nixlore.dev>
In-Reply-To: <488494.patch.bbc4f8a7ffca@nixpkgs.nixlore.dev>
References: <488494@nixpkgs.nixlore.dev> <488494.patch.bbc4f8a7ffca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488494#discussion_r2779975325
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hfsutils";
> +  version = "3.2.6";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.mars.org/hfs/hfsutils-${finalAttrs.version}.tar.gz";

```suggestion
    urls = [
      "https://fossies.org/linux/misc/old/hfsutils-${finalAttrs.version}.tar.gz"
      "https://ftp2.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-${finalAttrs.version}.tar.gz"
      "ftp://ftp.mars.org/hfs/hfsutils-${finalAttrs.version}.tar.gz"
    ];
```
https mirrors would be much preferred, ftp is not universally available (often blocked by corporate firewalls)
