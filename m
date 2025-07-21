From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:21:02 +0000
Message-ID: <427071.rc2220224708@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220224708
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +    pname = "pike-bootstrap";
> +    version = "8.0.1956";
> +
> +    src = fetchurl {
> +      # Using Debian's pike8.0-core package
> +      url = "http://deb.debian.org/debian/pool/main/p/pike8.0/pike8.0-core_${version}-1_amd64.deb";
> +      sha256 = "sha256-kDaP7GZOW9Wlzg9dSxi+Q8IYduIZneWSsFqRfNh1NFQ=";
> +    };

```suggestion
  pike-bootstrap = stdenv.mkDerivation (finalAttrs: {
    pname = "pike-bootstrap";
    version = "8.0.1956";

    src = fetchurl {
      # Using Debian's pike8.0-core package
      url = "http://deb.debian.org/debian/pool/main/p/pike8.0/pike8.0-core_${finalAttrs.version}-1_amd64.deb";
      sha256 = "sha256-kDaP7GZOW9Wlzg9dSxi+Q8IYduIZneWSsFqRfNh1NFQ=";
    };
```
