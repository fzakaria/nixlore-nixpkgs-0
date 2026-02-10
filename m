From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbutil: migrate to by-name
Date: Tue, 10 Feb 2026 16:43:06 +0000
Message-ID: <488835.rc2789085394@nixpkgs.nixlore.dev>
In-Reply-To: <488835.rc2785210972@nixpkgs.nixlore.dev>
References: <488835@nixpkgs.nixlore.dev> <488835.rc2785210972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488835#discussion_r2789085394
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbutil/package.nix b/pkgs/by-name/mb/mbutil/package.nix
> @@ -20,10 +18,11 @@ buildPythonApplication rec {
> [...]
>  
> -  build-system = [ setuptools ];
> +  build-system = [ python3Packages.setuptools ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
>    enabledTestPaths = [ "test/test.py" ];
> +  disabledTests = [ "test_utf8grid_disk_to_mbtiles" ];

added
