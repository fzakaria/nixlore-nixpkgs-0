From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blivet: fix dbus dependency
Date: Mon, 23 Mar 2026 23:45:51 +0000
Message-ID: <501855.rc2978229208@nixpkgs.nixlore.dev>
In-Reply-To: <501855.rc2977875979@nixpkgs.nixlore.dev>
References: <501855@nixpkgs.nixlore.dev> <501855.rc2977875979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501855#discussion_r2978229208
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix

Does anyone have sample code so that I could get blivet working to test this? I've tried the following:
```nix
  environment.systemPackages = with pkgs; [
    libblockdev
    (python3.withPackages (python-pkgs: with python-pkgs; [
      blivet
      libblockdev.python
    ]))
  ];
```
and see the following:
```
[root@nixos:~]# python
Python 3.13.12 (main, Feb  3 2026, 17:53:27) [GCC 15.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import blivet
... b = blivet.Blivet()
... 
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import blivet
  File "/nix/store/il2d2ay0lygmpvgcwk8wmwwkzw6vbfb0-python3-3.13.12-env/lib/python3.13/site-packages/blivet/__init__.py", line 76, in <module>
    _requested_plugins = blockdev.plugin_specs_from_names(_REQUESTED_PLUGIN_NAMES)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/il2d2ay0lygmpvgcwk8wmwwkzw6vbfb0-python3-3.13.12-env/lib/python3.13/site-packages/gi/module.py", line 120, in __getattr__
    raise AttributeError(f"{self.__name__!r} object has no attribute {name!r}")
AttributeError: 'gi.repository.BlockDev' object has no attribute 'plugin_specs_from_names'
```
