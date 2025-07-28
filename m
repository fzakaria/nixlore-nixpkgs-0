From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 15:58:35 +0000
Message-ID: <428733.rc2237075388@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.54999b7afdcc@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.54999b7afdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237075388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi-mcp/default.nix b/pkgs/development/python-modules/fastapi-mcp/default.nix
> @@ -64,6 +64,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTestPaths = [
> +    "tests/test_sse_real_transport.py"

Please, add a comment stating why we are skipping this test file.
