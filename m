From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Fri, 09 Jan 2026 12:33:19 +0000
Message-ID: <478390.rc2676029681@nixpkgs.nixlore.dev>
In-Reply-To: <478390.patch.8c965fc7a73c@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev> <478390.patch.8c965fc7a73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390#discussion_r2676029681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -1,59 +1,41 @@
> [...]
> -  pypaBuildFlags = [
> -    "--config-setting=--global-option=--dynamic-link-zstd"
> -  ];
> +  dependencies =
> +    lib.optionals (pythonOlder "3.13") [
> +      typing-extensions
> +    ]
> +    ++ lib.optionals (pythonOlder "3.14") [

```suggestion
```
No need because it's `null` on Python 3.14 anyway.
