From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: provide cross-compilers in buildGoModule instead of Go
Date: Sat, 26 Sep 2026 20:30:13 +0000
Message-ID: <565065.rc4112681706@nixpkgs.nixlore.dev>
In-Reply-To: <565065.rc4065117141@nixpkgs.nixlore.dev>
References: <565065@nixpkgs.nixlore.dev> <565065.rc4065117141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565065#discussion_r4112681706
X-GitHub-Login: GraysonTinker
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

@eveeifyeve Could you explain the difference here and why this is better? The old one was `mcfgthread`, which I understand to be superior.
