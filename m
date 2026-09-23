From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 5.0.1 -> 5.1.0
Date: Wed, 23 Sep 2026 08:53:11 +0000
Message-ID: <553227.rc4080650673@nixpkgs.nixlore.dev>
In-Reply-To: <553227.rc3897602510@nixpkgs.nixlore.dev>
References: <553227@nixpkgs.nixlore.dev> <553227.rc3897602510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553227#discussion_r4080650673
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
> @@ -13,34 +13,55 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE" buildType)
> +    (
> +      if z3' != null then
> +        lib.cmakeFeature "Z3_DIR" "${z3'.dev}/lib/cmake"
> +      else
> +        lib.cmakeFeature "CMAKE_DISABLE_FIND_PACKAGE_Z3" "On"
> +    )

I've given it another shot, @SuperSandro2000 can you take another look at it please?
