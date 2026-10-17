From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Sat, 17 Oct 2026 12:26:32 +0000
Message-ID: <564651.rc4302651617@nixpkgs.nixlore.dev>
In-Reply-To: <564651.patch.ba375ac045c0@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev> <564651.patch.ba375ac045c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#discussion_r4302651617
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -388,7 +388,17 @@ lib.extendMkDerivation {
>            python
>          ];
>  
> -      inherit __structuredAttrs strictDeps;
> +      __structuredAttrs =
> +        if attrs.__structuredAttrs or false then
> +          warn "Explicitly setting `__structuredAttrs = true;' for Python package ${name} is redundant" __structuredAttrs

```suggestion
          warn "Explicitly setting `__structuredAttrs = true;` for Python package ${name} is redundant" __structuredAttrs
```
