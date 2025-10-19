From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 17:38:24 +0000
Message-ID: <438322.rc2443412474@nixpkgs.nixlore.dev>
In-Reply-To: <438322.rc2443408951@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev> <438322.rc2443408951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443412474
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
> @@ -50,6 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installPhase = "mkdir -p $out; cp -R lib $out/";
>  
> +  passthru.tests = {
> +    test-version = runCommand "${finalAttrs.pname}-test" { } ''
> +      QT_QPA_PLATFORM="offscreen" ${
> +        lib.getExe (qtcreator.withPackages [ finalAttrs.finalPackage ])
> +      } --version > $out

"runCommand" requiring to produce non-empty $out. 
P.S: I've written this test similar to [alp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/al/alp/package.nix#L43) or [angular](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/an/angular-language-server/package.nix#L53)
