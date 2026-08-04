From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxing-cpp: enable old and new writers, 3.0.2 -> 3.1.1
Date: Tue, 04 Aug 2026 12:13:04 +0000
Message-ID: <548782.rc3712296551@nixpkgs.nixlore.dev>
In-Reply-To: <548782.patch.8d4e4d3de602@nixpkgs.nixlore.dev>
References: <548782@nixpkgs.nixlore.dev> <548782.patch.8d4e4d3de602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548782#discussion_r3712296551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zxing-cpp/default.nix b/pkgs/development/python-modules/zxing-cpp/default.nix
> @@ -18,32 +20,31 @@ buildPythonPackage {
> [...]
> -      --replace-fail "f'-DPython_EXECUTABLE={sys.executable}'," "f'-DPython_EXECUTABLE={sys.executable}', '-DZXING_DEPENDENCIES=LOCAL', '-DZXING_USE_BUNDLED_ZINT=OFF',"
> -  '';
> +  env = {
> +    nanobind_DIR = "${nanobind}/${python.sitePackages}/nanobind/cmake";
> +  };
>  
> -  dontUseCmakeConfigure = true;
> +  cmakeFlags = [

Why not inherit all flags just to be sure?
