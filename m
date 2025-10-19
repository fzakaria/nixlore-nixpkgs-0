From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.peeringdb: init at 2.3.0
Date: Sun, 19 Oct 2025 04:28:18 +0000
Message-ID: <444659.rc2442754874@nixpkgs.nixlore.dev>
In-Reply-To: <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev> <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659#discussion_r2442754874
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confu/default.nix b/pkgs/development/python-modules/confu/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  python,
> +  fetchPypi,
> +}:
> +
> +python.pkgs.buildPythonPackage rec {

if you're adding packages to `python-modules`, they already have Python packages in their scope (cuz they're called with `python3Packages.callPackage`, not the top-level one)
```suggestion
buildPythonPackage rec {
```
same applies to the rest of the files. make sure to fixup your edits to the respective commits
