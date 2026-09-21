From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: provide cross-compilers in buildGoModule instead of Go
Date: Mon, 21 Sep 2026 18:21:38 +0000
Message-ID: <565065.rc4065117141@nixpkgs.nixlore.dev>
In-Reply-To: <565065.patch.631a590dd1e4@nixpkgs.nixlore.dev>
References: <565065@nixpkgs.nixlore.dev> <565065.patch.631a590dd1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565065#discussion_r4065117141
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -394,6 +399,12 @@ lib.extendMkDerivation {
>            runHook postInstall
>          '';
>  
> +      # TODO: Does this need to go somewhere else?
> +      depsBuildTarget = lib.optional (stdenv.hostPlatform != stdenv.targetPlatform) targetCC;
> +
> +      #      Commented out because threads.package doesn't exist?
> +      #      depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;

threads.package does exist in the mingw package set. Run `pkgsCross.mingwW64.threads.package`.
