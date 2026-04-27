From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: transition from pytestFlagsArray (round 3) and ban pytestFlagsArray
Date: Mon, 27 Apr 2026 01:34:53 +0000
Message-ID: <513772.rc3144524569@nixpkgs.nixlore.dev>
In-Reply-To: <513772.rc3144378415@nixpkgs.nixlore.dev>
References: <513772@nixpkgs.nixlore.dev> <513772.rc3144378415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513772#discussion_r3144524569
X-GitHub-Login: emilazy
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

This is already a `throw`. Giving a release would make sense if it was a warning.
