From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add a python package 25.05
Date: Tue, 29 Jul 2025 08:49:34 +0000
Message-ID: <429300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429300
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a python 3 package, which I build with this code:

```
{ lib, rsync, buildPythonPackage, python3, python, poetry-core }:



buildPythonPackage rec {
  pname = "kpyutils";
  version = "0.1.0";
  disabled = python.pythonOlder "3.7";
  
  src = builtins.path { path = ./..; };

  nativeBuildInputs = [
    rsync
    poetry-core
  ];

  propagatedBuildInputs = with python.pkgs; [
    pyyaml
  ];

  format = "pyproject";
  
  unpackPhase = ''
    rsync -av --exclude='.venv' --exclude='.vscode' --exclude='.notifier' --no-perms --no-group --no-owner ${src}/ ./
  '';

  postInstall = ''
    # the pythonOutputDistHook will fail if this directory does not exist
    # even though whatever happened before already put all files in their proper paces
    mkdir -p $out/dist
  '';

  doCheck = false;
  # dontUnpack = true;

  meta = with lib; {
    description = "some utility functions";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
  };
}
```

I am not sure if this is the current way of building a python package. In fact it is very hard to figure out, what the current way of doing things is with nix anyways. Wherever you look (wiki, github, forum), you find different ways of doing things, many deprecated, many not working at all.

My question is, how can I include this package into nixpkgs, so that it is always available? the following approach does not seem to work:

```
{pkgs, ...}: {
  nixpkgs.overlays = [
    (final: prev: {
      python3Packages = prev.python3Packages // {
        kpyutils = prev.python3Packages.callPackage ./python-package.nix {};
      };
    })
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429300
