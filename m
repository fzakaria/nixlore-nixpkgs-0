From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xclim: init at 0.59.1
Date: Mon, 15 Dec 2025 10:23:50 +0000
Message-ID: <470973.rc2618825244@nixpkgs.nixlore.dev>
In-Reply-To: <470973.patch.c1fe6a13f1dd@nixpkgs.nixlore.dev>
References: <470973@nixpkgs.nixlore.dev> <470973.patch.c1fe6a13f1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470973#discussion_r2618825244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xclim/default.nix b/pkgs/development/python-modules/xclim/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "xclim";
> +  version = "0.59.1";
> +  pyproject = true;
> +  # disable test as all tests seems to be relying on network data
> +  # https://github.com/Ouranosinc/xclim/blob/e8ce9bf37083832517afb3375acc853191782d8f/tests/conftest.py#L314
> +  doCheck = false;

This also disables the `versionCheckHook`.
So, I would not disable the checks altogether. You can keep the comment and move it close to `nativeCheckInputs`.
