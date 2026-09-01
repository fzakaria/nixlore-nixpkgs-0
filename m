From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 5.0.1 -> 5.1.0
Date: Tue, 01 Sep 2026 06:22:59 +0000
Message-ID: <553227.rc3901325219@nixpkgs.nixlore.dev>
In-Reply-To: <553227.rc3897602510@nixpkgs.nixlore.dev>
References: <553227@nixpkgs.nixlore.dev> <553227.rc3897602510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553227#discussion_r3901325219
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

I would like to keep this in some variety so that users can easily override whether they want to use z3 with vampire. Simply with `vampire.override { z3' = null; }`. Would you prefer I just do something like this, to allow the easy disabling of the z3 version:
```suggestion
    ] ++ lib.optionals (z3' != null) [
        lib.cmakeFeature "Z3_DIR" "${z3'.dev}/lib/cmake"
```
Or would you prefer something like an extra `enableZ3` argument which defaults to true?
