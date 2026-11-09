From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Mon, 09 Nov 2026 20:59:30 +0000
Message-ID: <583516.rc4517911574@nixpkgs.nixlore.dev>
In-Reply-To: <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4517911574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +    dependencies:
> +    buildPackages.writeShellScript "ouster-sdk-stubgen-python" ''
> +      unset _PYTHON_HOST_PLATFORM _PYTHON_SYSCONFIGDATA_NAME \
> +        NIX_PYTHONPATH NIX_PYTHONPREFIX NIX_PYTHONEXECUTABLE
> +      export PYTHONPATH="${makePythonPath dependencies}"
> +      exec ${stdenv.hostPlatform.emulator buildPackages} ${python.interpreter} "$@"
> +    '';
> +  # Ouster replaces nb_func.cpp with a modified copy of nanobind 2.9.2 internals.

We really cannot avoid this?
