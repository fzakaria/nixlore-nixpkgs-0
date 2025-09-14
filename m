From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 14 Sep 2025 16:26:33 +0000
Message-ID: <442904.rc2347423336@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2347423336
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "portmaster";
> +  version = "2.0.25";
> +
> +  src = fetchurl {
> +    url = "https://updates.safing.io/latest/linux_amd64/packages/Portmaster_${version}_amd64.deb";

if it's FOSS, why not build from source? we only resort to binaries for unfree programs:

> Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
