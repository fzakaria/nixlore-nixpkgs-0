From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-server: 6.19.1 -> 6.19.2
Date: Wed, 18 Mar 2026 08:18:13 +0000
Message-ID: <500882.c4080571088@nixpkgs.nixlore.dev>
In-Reply-To: <500882@nixpkgs.nixlore.dev>
References: <500882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500882#issuecomment-4080571088
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this doesn't build on 8587acb79f65f58ab01202c863914d7d03c9bace
```shell
$ nix-build .  -A python3Packages.devpi-server.passthru.tests.version

========= 1127 passed, 1 deselected, 26 warnings in 258.67s (0:04:18) ==========
Finished executing pytestCheckPhase
pytestCheckPhase completed in 4 minutes 22 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
building '/nix/store/5n6ciyq6cfxc594lrimlc92i32ngq3aw-python3.13-devpi-server-6.19.2-test-version.drv'...
devpi-server --version returned a non-zero exit code.
Traceback (most recent call last):
  File "{{storeDir}}/bin/.devpi-server-wrapped", line 6, in <module>
    from devpi_server.main import main
  File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/main.py", line 10, in <module>
    from .config import MyArgumentParser
  File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/config.py", line 3, in <module>
    from . import fileutil
  File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/fileutil.py", line 3, in <module>
    from . import filestore
  File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/filestore.py", line 15, in <module>
    from devpi_common.metadata import splitbasename
  File "{{storeDir}}/lib/python3.13/site-packages/devpi_common/metadata.py", line 6, in <module>
    from packaging_legacy.version import parse as parse_version
ModuleNotFoundError: No module named 'packaging_legacy'
error: Cannot build '/nix/store/5n6ciyq6cfxc594lrimlc92i32ngq3aw-python3.13-devpi-server-6.19.2-test-version.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/drhjj0bf3y11gsjifxp6rl70adl10rh4-python3.13-devpi-server-6.19.2-test-version
       Last 15 log lines:
       > devpi-server --version returned a non-zero exit code.
       > Traceback (most recent call last):
       >   File "{{storeDir}}/bin/.devpi-server-wrapped", line 6, in <module>
       >     from devpi_server.main import main
       >   File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/main.py", line 10, in <module>
       >     from .config import MyArgumentParser
       >   File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/config.py", line 3, in <module>
       >     from . import fileutil
       >   File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/fileutil.py", line 3, in <module>
       >     from . import filestore
       >   File "{{storeDir}}/lib/python3.13/site-packages/devpi_server/filestore.py", line 15, in <module>
       >     from devpi_common.metadata import splitbasename
       >   File "{{storeDir}}/lib/python3.13/site-packages/devpi_common/metadata.py", line 6, in <module>
       >     from packaging_legacy.version import parse as parse_version
       > ModuleNotFoundError: No module named 'packaging_legacy'
       For full logs, run:
         nix log /nix/store/5n6ciyq6cfxc594lrimlc92i32ngq3aw-python3.13-devpi-server-6.19.2-test-version.drv
```
I have to look into it further, when I have more time.
