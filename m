From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPythonPackage: add pythonEnv passthru test
Date: Sun, 25 Oct 2026 01:47:43 +0000
Message-ID: <572557.rc4369273114@nixpkgs.nixlore.dev>
In-Reply-To: <572557.rc4302892555@nixpkgs.nixlore.dev>
References: <572557@nixpkgs.nixlore.dev> <572557.rc4302892555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557#discussion_r4369273114
X-GitHub-Login: booxter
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

I guess?.. I wonder if it's really impactful though.
