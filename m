From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.2.1
Date: Mon, 20 Jul 2026 15:46:32 +0000
Message-ID: <542504.rc3615577466@nixpkgs.nixlore.dev>
In-Reply-To: <542504.patch.2feca1813955@nixpkgs.nixlore.dev>
References: <542504@nixpkgs.nixlore.dev> <542504.patch.2feca1813955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542504#discussion_r3615577466
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    datamodel-code-generator
> +    pillow
> +  ];
> +
> +  # skip tests that need network access
> +  preCheck = ''
> +    rm tests/signatures/test_adapter_image.py
> +  '';

Why not disabledTestPaths?
```suggestion
  disabledTestPaths = [
    "tests/signatures/test_adapter_image.py"
  ];
```
should work, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
