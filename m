From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPythonPackage: add pythonEnv passthru test
Date: Sat, 17 Oct 2026 13:51:24 +0000
Message-ID: <572557.rc4302892555@nixpkgs.nixlore.dev>
In-Reply-To: <572557.patch.ca2a5e494831@nixpkgs.nixlore.dev>
References: <572557@nixpkgs.nixlore.dev> <572557.patch.ca2a5e494831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557#discussion_r4302892555
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -434,7 +434,22 @@ lib.extendMkDerivation {
> [...]
> -      // attrs.passthru or { };
> +      // attrs.passthru or { }
> +      // {
> +        tests =
> +          let
> +            tests = attrs.passthru.tests or { };
> +          in
> +          lib.warnIf (isPythonModule finalAttrs.passthru && lib.isDerivation tests)

Using `if cond then warn foo x else x` is apparently better for eval performance https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6068755595
