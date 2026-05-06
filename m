From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dftd3, python3Packages.[pyscf, simple-dft3]: update and fix builds
Date: Wed, 06 May 2026 21:48:43 +0000
Message-ID: <517332.rc3197712983@nixpkgs.nixlore.dev>
In-Reply-To: <517332.patch.d1bce9b3a918@nixpkgs.nixlore.dev>
References: <517332@nixpkgs.nixlore.dev> <517332.patch.d1bce9b3a918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517332#discussion_r3197712983
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
> @@ -9,23 +9,36 @@
> [...]
>  
> -  # pytest is also required for installation, not only testing
> -  nativeBuildInputs = [ pytestCheckHook ];
> +  pyproject = true;
> +
> +  build-system = [
> +    meson-python
> +    meson

I think `meson` itself belongs into `nativeBuildInputs`. According to the [manual](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters) only python dependencies belong into `build-system`.
