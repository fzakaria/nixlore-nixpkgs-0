From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a python package 25.05
Date: Tue, 29 Jul 2025 12:32:12 +0000
Message-ID: <429300.c3132291975@nixpkgs.nixlore.dev>
In-Reply-To: <429300@nixpkgs.nixlore.dev>
References: <429300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429300#issuecomment-3132291975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is, how can I include this package into nixpkgs

As in, to your systemPackages, or as in, a PR here?
```nix
nixpkgs.overlays = [
  (self: super: {
    kpyutils = super.python3Packages.callPackage ./python-package.nix {};
  })
];

systemPackages = with pkgs; [ kpyutils ];
```
```nix
{
  lib,
  rsync,
  buildPythonPackage,
  python,
  poetry-core,
  pyyaml,
}:

buildPythonPackage rec {
  pname = "kpyutils";
  version = "0.1.0";
  disabled = python.pythonOlder "3.7";
  pyproject = true;

  src = builtins.path { path = ./..; };

  build-system = [
    rsync
    poetry-core
  ];

  dependencies = [ pyyaml ];

  unpackPhase = ''
    runHook preUnpack

    rsync -av --exclude='.venv' --exclude='.vscode' --exclude='.notifier' --no-perms --no-group --no-owner ${src}/ ./

    runHook postUnpack
  '';

  postInstall = ''
    # the pythonOutputDistHook will fail if this directory does not exist
    # even though whatever happened before already put all files in their proper paces
    mkdir -p $out/dist
  '';

  doCheck = false;
  # dontUnpack = true;
}
```

Yes, things in the wiki/forum might be outdated, but they are a baseline/example from which to start.
As for github, there are outdated ways still used in some packages, which is why if you look at what is being done, you will see both treewide changes, but also singural packages being converted to the newest way of doing things, but since nixpkgs is so big, it will probably never have the newest way for everything.

So the best way to find out the way it is done now is to look at recently merged PRs which will follow the lastest way and also just look at [commits](https://github.com/NixOS/nixpkgs/commits/master/) in general to get a hang of what things have been done.
