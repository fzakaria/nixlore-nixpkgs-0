From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Sun, 18 Oct 2026 12:26:11 +0000
Message-ID: <564651.rc4307004985@nixpkgs.nixlore.dev>
In-Reply-To: <564651.rc4302652196@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev> <564651.rc4302652196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#discussion_r4307004985
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -388,7 +388,17 @@ lib.extendMkDerivation {
> [...]
> +        if attrs.__structuredAttrs or false then
> +          warn "Explicitly setting `__structuredAttrs = true;' for Python package ${name} is redundant" __structuredAttrs
> +        else
> +          __structuredAttrs;
> +
> +      strictDeps =
> +        if attrs.strictDeps or false then
> +          warn "Explicitly setting `strictDeps = true;' for Python package ${name} is redundant" strictDeps

Done.
