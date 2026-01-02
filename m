From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 18:33:05 +0000
Message-ID: <475389.rc2658213371@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#discussion_r2658213371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-key-value-shared-test/default.nix b/pkgs/development/python-modules/py-key-value-shared-test/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "py-key-value-shared-test";
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

Why not
```suggestion
  pyproject = true;
  inherit (py-key-value-shared) version src;
```
?
