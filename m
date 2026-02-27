From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Fri, 27 Feb 2026 19:17:40 +0000
Message-ID: <494500.c3974643788@nixpkgs.nixlore.dev>
In-Reply-To: <494500@nixpkgs.nixlore.dev>
References: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500#issuecomment-3974643788
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yes, some of the dependencies are unsupported on < 3.12.
2. The python-3.13 only is a head-scratcher. However...
3. Since all the plugin does is generate a changelog file inside the wheel, its dependency can be removed in `postPatch`.
4. [Hydra says](https://hydra.nixos.org/build/321712858/nixlog/2/tail) (python 3.14):
```Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed
```As a rule, you can't use a python application in place of a python library. `devpi-server` is shipped as a standalone library and a separate CLI (see https://devpi.net/docs/devpi/devpi/stable/%2Bd/index.html). The fix is to migrate devpi-server to a python library then build the app from that library.
