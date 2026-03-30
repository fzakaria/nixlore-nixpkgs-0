From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase91: init at 0.3.2
Date: Mon, 30 Mar 2026 22:57:04 +0000
Message-ID: <504526.rc3012589549@nixpkgs.nixlore.dev>
In-Reply-To: <504526.patch.201e2f3d10ab@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev> <504526.patch.201e2f3d10ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526#discussion_r3012589549
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybase91/default.nix b/pkgs/development/python-modules/pybase91/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  fetchFromGitHub,
> +  pythonOlder,
> +  rustPlatform,
> +  cargo,
> +  rustc,
> +}:
> +
> +buildPythonPackage rec {

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337


```suggestion
buildPythonPackage (finalAttrs: {
```
