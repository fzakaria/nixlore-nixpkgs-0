From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caringcaribou: init at 0.6
Date: Thu, 19 Feb 2026 15:28:54 +0000
Message-ID: <486665.rc2828533896@nixpkgs.nixlore.dev>
In-Reply-To: <486665.patch.a1239b823a07@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev> <486665.patch.a1239b823a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665#discussion_r2828533896
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caringcaribou/package.nix b/pkgs/by-name/ca/caringcaribou/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    python3Packages.setuptools
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    python-can
> +    doipclient
> +  ];
> +

```suggestion
 nativeCheckInputs = [
    python3Packages.pytestCheckHook
  ];

  disabledTestPaths = [
    # can.exceptions.CanInterfaceNotImplementedError: Unknown interface type "None"
    "caringcaribou/tests/test_iso_15765_2.py"
    "caringcaribou/tests/test_iso_14229_1.py"
    "caringcaribou/tests/test_module_uds.py"
  ];
```
I don't know if there is a way to make `can` work inside the sandbox but let's just disable them for now.
