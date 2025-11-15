From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 16:39:28 +0000
Message-ID: <461884.c3536658292@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536658292
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually adding in the correct environment variables makes it work, so it's probably 'just' a problem with the wrapper generator:
```sh
[nix-shell:~/nixpkgs]$ cat manual-wrapper.nix
{ pkgs ? import ./. { system = "x86_64-linux"; } }:

let
  pyEnv = pkgs.python3.buildEnv.override {
    extraLibs = [ pkgs.python3Packages.requests ];
    ignoreCollisions = true;
  };
  sp = "${pyEnv}/${pkgs.python3.sitePackages}";
in
pkgs.writeShellScript "manual-py-env" ''

  export NIX_PYTHONPATH="${sp}"
  export NIX_PYTHONPREFIX="${pyEnv}"

  ${pkgs.python3.interpreter} "$@"
''

[nix-shell:~/nixpkgs]$ nix-build manual-wrapper.nix; ./result -c "import requests; print(requests)"
/nix/store/nxcxf8y1nk3502zkksyx4widkjd564a9-manual-py-env
<module 'requests' from '/nix/store/2cdy906ya1hj6p6ywihzxgap94brkwng-python3-3.13.9-env/lib/python3.13/site-packages/requests/__init__.py'>
```
