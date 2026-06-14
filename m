From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 14:59:48 +0000
Message-ID: <531542.rc3409729507@nixpkgs.nixlore.dev>
In-Reply-To: <531542.rc3409399671@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.rc3409399671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409729507
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    httpx
> +  ];
> +
> +  # websockets in nixpkgs is 16.0 but wheel metadata says <16
> +  # Remove from metadata check but keep in dependencies
> +  pythonRemoveDeps = [ "websockets" ];
> +
> +  doCheck = false;

actually they are included in the Github source, but need Pytest (with `pytest-asyncio`) to run:
```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
  ];
```
and they all pass:
```
python3.13-lark-oapi> ======================= 658 passed, 8 warnings in 11.03s =======================
```
