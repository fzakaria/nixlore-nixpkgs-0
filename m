From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxing-cpp: enable old and new writers, 3.0.2 -> 3.1.1
Date: Tue, 04 Aug 2026 14:17:02 +0000
Message-ID: <548782.rc3713358699@nixpkgs.nixlore.dev>
In-Reply-To: <548782.rc3712296551@nixpkgs.nixlore.dev>
References: <548782@nixpkgs.nixlore.dev> <548782.rc3712296551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548782#discussion_r3713358699
X-GitHub-Login: NyCodeGHG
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

upstream only enables the new writers for the python bindings by default, not sure if we should deviate from that
