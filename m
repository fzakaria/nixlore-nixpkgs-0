From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 09:45:48 +0000
Message-ID: <439788.rc2318414450@nixpkgs.nixlore.dev>
In-Reply-To: <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev> <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#discussion_r2318414450
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  mirror = "https://get.geo.opera.com/pub/opera/desktop";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "opera";
> +  version = "121.0.5600.50";
> +
> +  src = fetchurl {
> +    url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";

```suggestion
    url = "${mirror}/${finalAttrs.version}/linux/opera-stable_${finalAttrs.version}_amd64.deb";
```
relying on `pname` is not a reliable pattern
