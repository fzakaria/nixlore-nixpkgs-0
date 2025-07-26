From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Sat, 26 Jul 2025 15:37:37 +0000
Message-ID: <426830.rc2233047653@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2232924249@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2232924249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2233047653
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    python3Packages.soupsieve
> +    python3Packages.typing-extensions
> +    python3Packages.webencodings
> +    groff
> +  ];
> +
> +  # cppman pins all dependency versions via requirements.txt as install_requires, causing this check to fail.
> +  dontCheckRuntimeDeps = true;

Using `pythonRelaxDeps = true` will lead to this error:

```
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for cppman-0.5.9-py3-none-any.whl
       >   - bs4 not installed
       For full logs, run:
         nix log /nix/store/m6654xib90mgblnr3gziqvapfjfs6yiw-cppman-0.5.9.drv
```

[bs4](https://pypi.org/project/bs4/) is required in [cppman's requirements.txt](https://github.com/aitjcize/cppman/blob/0.5.9/requirements.txt#L2). However, this is merely a dummy package and is not included in Nixpkgs.

I could submit a PR to `cppman` to remove it, but for now `dontCheckRuntimeDeps = true;` seems to be the sole workaround.
