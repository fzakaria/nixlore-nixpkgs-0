From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 20:04:27 +0000
Message-ID: <477313.rc2972009463@nixpkgs.nixlore.dev>
In-Reply-To: <477313.rc2971857019@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.rc2971857019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2972009463
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix

I tried running 
```sh
maintainers/scripts/update-python-libraries pkgs/development/python-modules/snappy/default.nix
```
with SnapPy version 3.2 in my working tree and the update script got caught up by the tag names being in the format `v[0-9\.]+_as_released`:

```
ERROR:root:Failed to fetch releases for snappy
Traceback (most recent call last):
  File "***/nixpkgs/pkgs/by-name/up/update-python-libraries/update-python-libraries.py", line 466, in _update_package
    new_version, new_sha256, prefix = FETCHERS[fetcher](
                                      ~~~~~~~~~~~~~~~~~^
        attr_path, pname, extension, version, target
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "***/nixpkgs/pkgs/by-name/up/update-python-libraries/update-python-libraries.py", line 301, in _get_latest_version_github
    version = _determine_latest_version(current_version, target, versions)
  File "***/nixpkgs/pkgs/by-name/up/update-python-libraries/update-python-libraries.py", line 226, in _determine_latest_version
    return (max(sorted(versions))).raw_version
            ~~~^^^^^^^^^^^^^^^^^^
ValueError: max() iterable argument is empty
WARNING:root:Path ***/nixpkgs/pkgs/development/python-modules/snappy/default.nix: Unable to find correct package using these pnames: ['snappy']
```

I couldn't find a way to tell the `update-python-libraries` script how to parse the tag names.
