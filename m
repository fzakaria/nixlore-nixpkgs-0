From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerview: init at 2025.1.1
Date: Mon, 11 Aug 2025 17:09:40 +0000
Message-ID: <432590.rc2267470521@nixpkgs.nixlore.dev>
In-Reply-To: <432590.patch.8115523decfa@nixpkgs.nixlore.dev>
References: <432590@nixpkgs.nixlore.dev> <432590.patch.8115523decfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432590#discussion_r2267470521
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

*Nothing blocking, just a small question*

I see both `python3.pkgs` and `python3Packages` for `buildPython[xxx]` derivations. They seem to be a slight preference(?) for `python3Packages`:

- [`python.pkgs.buildPythonApplication`: 538 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+python3.pkgs.buildPythonApplication&type=code)
- [`python3Packages.buildPythonApplication`: 676 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+python3Packages.buildPythonApplication&type=code)

and for `buildPythonPackage`:

- [`python3.pkgs.buildPythonPackage`: 18 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+python3.pkgs.buildPythonPackage&type=code)
- [`python3Packages.buildPythonPackage`: 57 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+python3Packages.buildPythonPackage&type=code)

Do you know what is happening here? Should we recommend one above another?
