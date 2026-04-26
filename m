From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: transition from pytestFlagsArray (round 3) and ban pytestFlagsArray
Date: Sun, 26 Apr 2026 23:56:15 +0000
Message-ID: <513772.rc3144378415@nixpkgs.nixlore.dev>
In-Reply-To: <513772.patch.82da9cf45c21@nixpkgs.nixlore.dev>
References: <513772@nixpkgs.nixlore.dev> <513772.patch.82da9cf45c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513772#discussion_r3144378415
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -439,6 +442,19 @@ lib.extendMkDerivation {
> [...]
> +      let
> +        deprecatedFlagNotEmpty =
> +          attrs ? pytestFlagsArray && attrs.pytestFlagsArray != null && attrs.pytestFlagsArray != [ ];
> +        pos = builtins.unsafeGetAttrPos "pytestFlagsArray" attrs;
> +      in
> +      {
> +        ${if deprecatedFlagNotEmpty then "pytestFlagsArray" else null} = throw ''
> +          buildPythonPackage: Deprecated flag pytestFlagsArray found at ${pos.file}:${toString pos.line}

```suggestion
          buildPythonPackage: Deprecated flag pytestFlagsArray found at ${pos.file}:${toString pos.line}. It will be removed in 26.11
```
