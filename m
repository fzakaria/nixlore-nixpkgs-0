From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:05:59 +0000
Message-ID: <453948.rc2445866077@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.8017563e0860@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.8017563e0860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445866077
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plfit/package.nix b/pkgs/by-name/pl/plfit/package.nix
> @@ -3,7 +3,7 @@
>    fetchFromGitHub,
>    lib,
>    llvmPackages,
> -  python ? null,
> +  withPython ? null,

I feel it is likely preferable to do one of
```suggestion
  withPythonPackage ? null,
```
or
```suggestion
  withPython ? false,
  python3,
```
as I would assume `withPython` would be a boolean controlling Python support. `python3 = python;` is already a common override in the Python package set.
