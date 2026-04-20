From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Mon, 20 Apr 2026 13:59:28 +0000
Message-ID: <500048.rc3111201130@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3111201130
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -1,79 +1,108 @@
> [...]
> +  passthru = {
> +    tests.simple-js = testers.runCommand {
> +      # Based on https://github.com/extism/js-pdk/tree/v1.6.0/examples/simple_js
> +      name = "${finalAttrs.pname}-simple-js-test";
> +      nativeBuildInputs = [
> +        finalAttrs.finalPackage
> +
> +        binaryen

Is there a `propagated<something>Inputs` we should use to ensure binaryen is available when extism-js is in use? Afaik binaryen is needed to compile wasi programs.
