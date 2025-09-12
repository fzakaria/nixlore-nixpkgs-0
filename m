From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 20:49:44 +0000
Message-ID: <442206.c3286785944@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286785944
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xonsh set dontWrapPythonProgram=true; since wrap-python-hook will append path when wrapping xonsh, which xonsh does not want serving as a shell. By the meantime, xonsh need to be aware of it's python dependencies. This is done by bundle xonsh into the python-env, which set NIX_PYTHONPATH to python-env's sitePackages. In fact, we can't run nixpkgs#{python3Packages.xonsh}/bin/xonsh barely.

If we add sitePackages  "../${python.sitePackges}" relative to sys.argv[0] , xonsh will not work if we do not copy/ln sitePackages directory, see
https://github.com/NixOS/nixpkgs/blob/ab0f3607a6c7486ea22229b92ed2d355f1482ee0/pkgs/by-name/xo/xonsh/package.nix#L10-L27

If we replace python3Packages.xonsh}/bin/xonsh shebang with the actual python-env.interpreter, then xonsh will works fine.  IMO, this is effectively the same as using NIX_PYTHONPATH.
