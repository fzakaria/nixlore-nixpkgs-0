From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 2.1.6 -> 3.0.10
Date: Sun, 07 Jun 2026 15:02:07 +0000
Message-ID: <522443.rc3369568182@nixpkgs.nixlore.dev>
In-Reply-To: <522443.patch.c6ea261c3adf@nixpkgs.nixlore.dev>
References: <522443@nixpkgs.nixlore.dev> <522443.patch.c6ea261c3adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522443#discussion_r3369568182
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -48,16 +51,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    ++ (with python3Packages; [ pytestCheckHook ]);
>  
> -  disabledTestPaths = [
> -    # requires network
> -    "tests/e2e/test_rclip.py"
> +  checkInputs = with python3Packages; [
> +    jinja2
>    ];

i believe this should go in nativeCheckInputs?
