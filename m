From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 13 Jul 2026 18:00:37 +0000
Message-ID: <535285.rc3572983667@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3572983667
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    }"
> +    # The dashboard requires esphome to be importable
> +    # dependencies are added to show better error messages
> +    "--prefix PYTHONPATH : $out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> +    "--set ESPHOME_USE_SUBPROCESS ''"
> +    # https://github.com/NixOS/nixpkgs/issues/362193
> +    "--set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python'"

```suggestion
```
Hardcode those things in the source code instead.
