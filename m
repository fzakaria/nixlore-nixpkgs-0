From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: modernize
Date: Wed, 15 Jul 2026 16:25:38 +0000
Message-ID: <540637.rc3589017167@nixpkgs.nixlore.dev>
In-Reply-To: <540637.patch.1caabe30b421@nixpkgs.nixlore.dev>
References: <540637@nixpkgs.nixlore.dev> <540637.patch.1caabe30b421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540637#discussion_r3589017167
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
> @@ -31,6 +35,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    pythonImportsCheck = [ "kalamine" ];
>  
> +  disabledTestPaths = [
> +    "tests/test_macos.py" # requires a file not included in the src tree
> +  ];

The test should not be disabled as the (source) files are indeed provided in `kalamine`, see how the `Makefile` does it https://github.com/OneDeadKey/kalamine/blob/a9724bf6e93a34c740f9349b8811b2e51cc62c41/Makefile#L39

This should be replaced by:

```suggestion
    preCheck = ''
    python -m kalamine.cli build layouts/*.toml
  '';
```
