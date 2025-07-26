From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Sat, 26 Jul 2025 15:28:58 +0000
Message-ID: <426830.rc2233033954@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2232924467@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2232924467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2233033954
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "cppman";
> +    tag = version;
> +    hash = "sha256-iPJR4XAjNrBhFHZVOATPi3WwTC1/Y6HK3qmKLqbaK98=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    wheel

Remove `distutils` will cause this error:
```
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Traceback (most recent call last):
       >   File "/build/tmpmz8dw1zy.py", line 1, in <module>
       >     from distutils.util import byte_compile
       > ModuleNotFoundError: No module named 'distutils'
       > error: command '/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/bin/python3.13' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/vr5vg3j484w90hv5pgq8d4jdx22dg3qi-cppman-0.5.9.drv
```
