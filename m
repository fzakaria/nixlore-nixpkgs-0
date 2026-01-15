From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Thu, 15 Jan 2026 19:58:11 +0000
Message-ID: <479203.rc2695760565@nixpkgs.nixlore.dev>
In-Reply-To: <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
References: <479203@nixpkgs.nixlore.dev> <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203#discussion_r2695760565
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ];
> +in
> +stdenv.mkDerivation {
> +  pname = "magicq";
> +  version = "1.9.7.3";
> +
> +  src = fetchurl {
> +    url = "https://secure.chamsys.co.uk/downloads/v1_9_7_3/magicq_ubuntu_v1_9_7_3.deb";

You could convert the version to avoid having to manually specify it here with something similar like this.
```nix
src_version = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
```
