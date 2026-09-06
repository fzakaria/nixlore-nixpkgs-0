From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymap3d: init at 3.2.0
Date: Sun, 06 Sep 2026 15:41:56 +0000
Message-ID: <560335.rc3944449233@nixpkgs.nixlore.dev>
In-Reply-To: <560335.patch.679283fd1bf0@nixpkgs.nixlore.dev>
References: <560335@nixpkgs.nixlore.dev> <560335.patch.679283fd1bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560335#discussion_r3944449233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymap3d/default.nix b/pkgs/development/python-modules/pymap3d/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    # tests missing an optional dependency skip themselves
> +    nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.core;
> +
> +    pythonImportsCheck = [ "pymap3d" ];
> +
> +    passthru.tests = {
> +      # the full suite minus the matlab-engine tests
> +      full = pymap3d.overridePythonAttrs (old: {

```suggestion
      full = finalAttrs.finalPackage (old: {
```
