From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: ensure pexpect available for tests
Date: Sat, 15 Nov 2025 01:33:29 +0000
Message-ID: <461779.rc2529373301@nixpkgs.nixlore.dev>
In-Reply-To: <461779.patch.6e211d9ab5a4@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev> <461779.patch.6e211d9ab5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779#discussion_r2529373301
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -317,6 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
>    preConfigure = ''
>      patchShebangs ./build_tools/git_version_gen.sh
>      patchShebangs ./tests/test_driver.py
> +    substituteInPlace ./tests/test_driver.py --replace-warn '"python3",' '"${testPython}/bin/python3",'

Why is this required on Darwin and not Linux?
