From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:11:26 +0000
Message-ID: <532805.rc4558078366@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558078366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -125,121 +162,47 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
>    pythonImportsCheck = [ "atopile" ];
>  
> +  # The 0.15 test suite was restructured (tests moved under src/, top-level
> +  # test/ dir removed) and most of it needs network access (JLCPCB part picker),
> +  # KiCad, and example builds that don't work in the sandbox. Rely on the import
> +  # check and `ato --version` for smoke testing instead.
> +  doCheck = false;

```suggestion
```
All tests run in the `checkPhase` with `buildPython*`
