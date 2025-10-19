From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 18:02:34 +0000
Message-ID: <438322.rc2443421747@nixpkgs.nixlore.dev>
In-Reply-To: <438322.rc2443408951@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev> <438322.rc2443408951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443421747
X-GitHub-Login: K900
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

That's a weird idiom, but OK, whatever.
