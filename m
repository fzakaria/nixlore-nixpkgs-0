From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zenoh: 1.9.0 -> 1.10.0
Date: Sun, 16 Aug 2026 23:59:01 +0000
Message-ID: <553427.rc3793142786@nixpkgs.nixlore.dev>
In-Reply-To: <553427.rc3792748232@nixpkgs.nixlore.dev>
References: <553427@nixpkgs.nixlore.dev> <553427.rc3792748232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553427#discussion_r3793142786
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
> @@ -9,21 +9,26 @@
> [...]
> +    hash = "sha256-gCdiJ7FoBa5oHQJJ9Alhl+3Zei2FwYMXOqIaBzN+hh0=";
>    };
>  
> +  preConfigure = ''
> +    substituteInPlace ./pyproject.toml --replace \
> +      'name = "eclipse-zenoh"' 'name = "zenoh"'
> +  '';
> +

I think pythonMetadataCheckPhase also looks for the `depends` attribute of `pyproject.toml`, and double check the `.dist-info` metadata of each dependency.

So if somone make a package with eg `uv add eclipse-zenoh`, I guess this would fail.

But it's too hot here for me to be able to express things with words, sorry, here is an example https://github.com/markuskowa/nixpkgs/pull/4
```
$ nix build -L .#python3Packages.zenoh.tests.zenoh-test
[…]
zenoh-test> pypa build flags: --no-isolation --outdir dist/ --wheel
zenoh-test> * Getting build dependencies for wheel...
zenoh-test> * Building wheel...
zenoh-test> Successfully built zenoh_test-0.1.0-py3-none-any.whl
zenoh-test> Finished creating a wheel...
zenoh-test> Finished executing pypaBuildPhase
zenoh-test> Running phase: pythonRuntimeDepsCheckHook
zenoh-test> Executing pythonRuntimeDepsCheck
zenoh-test> Checking runtime dependencies for zenoh_test-0.1.0-py3-none-any.whl
zenoh-test>   - eclipse-zenoh not installed
error: Cannot build '/nix/store/lwz9zkw8qjnwm3rmh2srkb55gngcgxv2-zenoh-test.drv'.
```

so it is pythonRuntimeDepsCheck and not pythonMetadataCheckPhase this time
