From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Sat, 01 Aug 2026 21:20:56 +0000
Message-ID: <545869.c5153493250@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5153493250
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot build your last commit after rebasing onto `master`:
```
error: Cannot build '/nix/store/8i22qcjm8d3iy20b79mkpvhd77ywhi9n-anki-26.08.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/02hr4c8bmrs2nkvriagc3f50jrn1v2xs-anki-26.08-man
         /nix/store/8g3sb6bkb4bcz60jbl55ya792mfdv3cs-anki-26.08-doc
         /nix/store/jx92pmiblclnwwv6i2i31qm31dqhbz7q-anki-26.08-lib
         /nix/store/zyx7jbzgkh8nlffdgvxk2h5iznifmrwn-anki-26.08
       Last 25 log lines:
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pyproject-hooks/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pyqt6/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pyqt6-sip/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pyqt6-webengine/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pytest/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pytest-mock/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/python-dateutil/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/python-discovery/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/python-slugify/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pyyaml/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/referencing/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/requests/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/rich/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/rpds-py/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/ruff/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/send2trash/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/setuptools/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/shellingham/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/six/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/smmap/
       >   × No solution found when resolving dependencies:
       >   ╰─▶ Because annotated-doc was not found in the cache and you require
       >       annotated-doc, we can conclude that your requirements are unsatisfiable.
       >
       > hint: Packages were unavailable because the network was disabled. When the network is disabled, registry packages may only be read from the cache.
       For full logs, run:
         nix-store -l /nix/store/8i22qcjm8d3iy20b79mkpvhd77ywhi9n-anki-26.08.drv
```

I also attempted to upgrade to `26.08`, but the packages that need to be added to `pythonDeps` grew out of control:
https://github.com/haansn08/nixpkgs/blob/anki-26.08/pkgs/by-name/an/anki/package.nix
