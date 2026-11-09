From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Mon, 09 Nov 2026 20:57:54 +0000
Message-ID: <583516.rc4517896821@nixpkgs.nixlore.dev>
In-Reply-To: <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4517896821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      --replace-fail "['--sdk-log-level', 'debug', 'util'])"$'\n    assert result.exit_code == 0' "['--sdk-log-level', 'debug', 'util'])"$'\n    assert result.exit_code == 2'
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    # Stub generation imports target bindings; configuration uses build Python.
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'file(TO_CMAKE_PATH ''${Python_EXECUTABLE} NB_Python_EXECUTABLE)' \
> +      'set(NB_Python_EXECUTABLE "${stubgenPython finalAttrs.passthru.dependencies}")'
> +  '';

This should really be a few patch files
