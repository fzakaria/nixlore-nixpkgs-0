From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformioPackages: move packages inside to top-level
Date: Tue, 02 Sep 2025 20:22:01 +0000
Message-ID: <437191.rc2317075995@nixpkgs.nixlore.dev>
In-Reply-To: <437191.patch.2e074e65372a@nixpkgs.nixlore.dev>
References: <437191@nixpkgs.nixlore.dev> <437191.patch.2e074e65372a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437191#discussion_r2317075995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3970,7 +3970,7 @@ with pkgs;
>      inherit (darwin) DarwinTools;
>    };
>  
> -  platformioPackages = dontRecurseIntoAttrs (callPackage ../development/embedded/platformio { });
> +  platformioPackages = recurseIntoAttrs (callPackage ../development/embedded/platformio { });
>    platformio =
>      if stdenv.hostPlatform.isLinux then
>        platformioPackages.platformio-chrootenv

I looked into this a bit and I think the best thing to do might actually be to... migrate `platformio-core` and `platformio-chrootenv` to `by-name` as two packages. And then keep the `platformio = if ...` in all-packages.

Removes `platformIoPackages`, which doesn't appear on NixOS search anyway.
