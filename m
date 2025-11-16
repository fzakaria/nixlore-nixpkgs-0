From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: ensure pexpect available for tests
Date: Sun, 16 Nov 2025 12:21:38 +0000
Message-ID: <461779.rc2531920204@nixpkgs.nixlore.dev>
In-Reply-To: <461779.rc2529373301@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev> <461779.rc2529373301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779#discussion_r2531920204
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -317,6 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
>    preConfigure = ''
>      patchShebangs ./build_tools/git_version_gen.sh
>      patchShebangs ./tests/test_driver.py
> +    substituteInPlace ./tests/test_driver.py --replace-warn '"python3",' '"${testPython}/bin/python3",'

It's propably due to a hardcoded subprocess. It seems it finds PEXPECT (due to patchShebangs and python3 haveing PEXPECT available) and then calling a subprocess with `python3` which does not resolve to the sandboxed python environment with PEXPECT but to the system python3:

https://github.com/fish-shell/fish-shell/blob/289057f981cc6ff125bfbde87e798027eb69fa88/tests/test_driver.py#L336-L346
