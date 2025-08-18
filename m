From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Mon, 18 Aug 2025 20:16:20 +0000
Message-ID: <430126.rc2283367277@nixpkgs.nixlore.dev>
In-Reply-To: <430126.rc2282685707@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.rc2282685707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2283367277
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    tag = "release/v${version}";
> +    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
> +  };
> +
> +  doCheck = true;

woops, sorry :D

Also it seems to cause an error:
```
error: builder for '/nix/store/ijhhy291glr87n55j9k8cpmpav6pwy0f-rnsh-0.1.5.drv' failed with exit code 2;
       last 25 log lines:
       > tests/test_rnsh.py:111
       >   /build/source/tests/test_rnsh.py:111: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > tests/test_rnsh.py:159
       >   /build/source/tests/test_rnsh.py:159: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > tests/test_rnsh.py:175
       >   /build/source/tests/test_rnsh.py:175: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > tests/test_rnsh.py:191
       >   /build/source/tests/test_rnsh.py:191: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > tests/test_rnsh.py:207
       >   /build/source/tests/test_rnsh.py:207: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tty_test.py - TypeError: unsupported format string passed to NoneType.__format__
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ======================== 21 warnings, 1 error in 0.25s =========================
       For full logs, run 'nix log /nix/store/ijhhy291glr87n55j9k8cpmpav6pwy0f-rnsh-0.1.5.drv'.
 ```
