From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 18:26:54 +0000
Message-ID: <491271.rc2818468534@nixpkgs.nixlore.dev>
In-Reply-To: <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev> <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#discussion_r2818468534
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
>    # ignore tests which call to remote host
> -  checkPhase = ''
> -    pytest -k 'not truecase'
> -  '';
> +  disabledTests = [
> +    "truecase"
> +  ];

```suggestion
  disabledTestPaths = [
    "test/test_truecaser.py::TestTruecaser"
  ];
```
