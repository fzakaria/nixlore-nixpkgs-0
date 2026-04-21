From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icey: init at 2.5.1
Date: Tue, 21 Apr 2026 10:45:23 +0000
Message-ID: <504863.rc3116855956@nixpkgs.nixlore.dev>
In-Reply-To: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev> <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863#discussion_r3116855956
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      cp -R ${vendoredLibuv} .nix-vendored/libuv
> +      cp -R ${vendoredLlhttp} .nix-vendored/llhttp
> +      cp -R ${vendoredZlib} .nix-vendored/zlib
> +      chmod -R u+w .nix-vendored
> +      cmakeFlagsArray+=(
> +        "-DFETCHCONTENT_SOURCE_DIR_LIBUV=$PWD/.nix-vendored/libuv"
> +        "-DFETCHCONTENT_SOURCE_DIR_LLHTTP=$PWD/.nix-vendored/llhttp"
> +        "-DFETCHCONTENT_SOURCE_DIR_ZLIB=$PWD/.nix-vendored/zlib"

i think you can also skip the copy's and link directly to the ${vendoredLib..}s
```suggestion
      cmakeFlags = [
        "-DFETCHCONTENT_SOURCE_DIR_LIBUV=${vendoredLibuv}"
        "-DFETCHCONTENT_SOURCE_DIR_LLHTTP=${vendoredLibhttp}"
        "-DFETCHCONTENT_SOURCE_DIR_ZLIB=${vendoredZLib}"
      ];
```
