From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-tuwunel: fix gcc & rustc leaking into closure
Date: Sun, 16 Nov 2025 22:44:00 +0000
Message-ID: <462394.rc2532293014@nixpkgs.nixlore.dev>
In-Reply-To: <462394.rc2532285598@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev> <462394.rc2532285598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394#discussion_r2532293014
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -158,6 +159,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      '';
>    doCheck = true;
>  
> +  postInstall = ''
> +    # fix rustc leaking into the runtime closure (it writes crate compilation commands into the executable)
> +    sed -i 's|${rustc-unwrapped}|/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${rustc-unwrapped.name}|g' $out/bin/tuwunel

Maybe I'm misunderstanding how `nuke-refs` would work here, but doesn't it invalidate **all** store paths, including those actually needed by the binary? Also, you can only _exclude_ store paths from being nuked; there's no option for a whitelist. Excluding every store path _but_ `rustc-unwrapped` would be extremely tedious.
