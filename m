From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:41:03 +0000
Message-ID: <517456.rc4645085969@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.111132a3f67c@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.111132a3f67c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645085969
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
> @@ -17,15 +34,58 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
> +  ];
> +
> +  preInstallCheck = ''
> +    export PATH=$out/bin:$PATH
> +    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
> +  '';

Hold on is this not straight up done in the standard python package / normal package setup hooks?
