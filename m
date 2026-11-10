From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Tue, 10 Nov 2026 08:31:24 +0000
Message-ID: <583516.rc4522662193@nixpkgs.nixlore.dev>
In-Reply-To: <583516.rc4517911574@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.rc4517911574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4522662193
X-GitHub-Login: kylemanna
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

Yes, I'm going to update it to use the `nixpkgs` `nanobind` and drop the extra error handling stuff it otherwise hacks in.
