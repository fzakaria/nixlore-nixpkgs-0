From: "armin-th" <armin-th@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qgis
Date: Wed, 29 Jul 2026 08:46:23 +0000
Message-ID: <545115.c5115257740@nixpkgs.nixlore.dev>
In-Reply-To: <545115@nixpkgs.nixlore.dev>
References: <545115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545115#issuecomment-5115257740
X-GitHub-Login: armin-th
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot reproduce on `master` (2026-07-28), the failing check may have been fixed.

I can reproduce on master right now, so I think this issue should be open until we close #544955
```
$ nix flake update
warning: updating lock file "/home/bob/repos/nixos-conf/nixos/flake.lock":
• Updated input 'home-manager':
    'github:nix-community/home-manager/cbb77679b3d992c8b62f884cd3a84af534a28621?narHash=sha256-kGJTc0oEUQuEwV66lSlMxYtOEtpk9N/HS43k%2BrFAvs8%3D' (2026-07-27)
  → 'github:nix-community/home-manager/e705714e918c3b11affcdd15db2cbe3a070420a0?narHash=sha256-DScBkW0fOgpGPK2trNoX3ryLTlaC14%2BgglFo/BhGJ4g%3D' (2026-07-29)
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/d10ce5fd5962dc368e2c4cc8df6c9c645fe8dc68?narHash=sha256-HmKXwBDQEe85O6nwMSdn8QheXqBOyPhcs2TFtXbBf1c%3D' (2026-07-28)
  → 'github:NixOS/nixpkgs/f59a4ca6c3524a074922c437a4f6a7219285ec76?narHash=sha256-iepoxrQhb6WiBcGzBgcEO6KXwswIuR83zckmuXFWZGU%3D' (2026-07-29)
```
when I run `nixos-rebuild switch --sudo`
```
Executing pythonMetadataCheckPhase
Traceback (most recent call last):
  File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for qscintilla-qt6
```
