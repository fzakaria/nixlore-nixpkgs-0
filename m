From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 2.1.4 -> 2.2.1
Date: Tue, 31 Mar 2026 22:25:54 +0000
Message-ID: <505448.rc3018751316@nixpkgs.nixlore.dev>
In-Reply-To: <505448.rc3018344885@nixpkgs.nixlore.dev>
References: <505448@nixpkgs.nixlore.dev> <505448.rc3018344885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505448#discussion_r3018751316
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -62,6 +65,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Fix hash mismatch
> +    rm vendor/printf/printf.c
> +
> +    # Set correct sys.executable
> +    substituteInPlace "tests/test_on_off_windows.py" \
> +      --replace-fail "sys.executable" "\"${pythonPath}\""
> +    substituteInPlace "tests/test_multiprocessing_pool_spawn.py" \
> +      --replace-fail "sys.executable" "\"${pythonPath}\""

Nice! Done (and thank you)
