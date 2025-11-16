From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: ensure pexpect available for tests
Date: Sun, 16 Nov 2025 11:12:24 +0000
Message-ID: <461779.rc2531829552@nixpkgs.nixlore.dev>
In-Reply-To: <461779.rc2529373301@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev> <461779.rc2529373301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779#discussion_r2531829552
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -317,6 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
>    preConfigure = ''
>      patchShebangs ./build_tools/git_version_gen.sh
>      patchShebangs ./tests/test_driver.py
> +    substituteInPlace ./tests/test_driver.py --replace-warn '"python3",' '"${testPython}/bin/python3",'

But patching shebangs in `./tests/test_driver.py` should point it to the nixpkgs python, no? I think something else is going on. Are `nativeCheckInputs` available in `preConfigure` (for `patchShebangs` to pick up)?

Maybe moving python to `nativeBuildInputs` would fix it. Or moving test shebang patching to the check phase.
