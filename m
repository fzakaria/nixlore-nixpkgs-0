From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wsjtx: 2.7.0 -> 3.0.0
Date: Tue, 14 Apr 2026 22:09:23 +0000
Message-ID: <507145.c4247501308@nixpkgs.nixlore.dev>
In-Reply-To: <507145@nixpkgs.nixlore.dev>
References: <507145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507145#issuecomment-4247501308
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont have a radio hooked up to this machine but `wsjtx` and `wsjtz` seem to launch appropriately.

I cannot verify `openwebrx` since it seems like assumes some paths about the system (but that doesnt seem related to this):
```
$ openwebrx
/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/controllers/template.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources


OpenWebRX - Open Source SDR Web App for Everyone!  | for license see LICENSE file in the package
_________________________________________________________________________________________________

Author contact info:    Jakob Ketterl, DD5JFK <dd5jfk@darc.de>
Documentation:          https://github.com/jketterl/openwebrx/wiki
Support and info:       https://groups.io/g/openwebrx


2026-04-14 22:07:24,730 - owrx.__main__ - INFO - OpenWebRX version v1.2.2 starting up...
Traceback (most recent call last):
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/bin/.openwebrx-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/__main__.py", line 68, in main
    return start_receiver()
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/__main__.py", line 91, in start_receiver
    Config.validateConfig()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/__init__.py", line 35, in validateConfig
    Config.get()
    ~~~~~~~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/__init__.py", line 25, in get
    Config.sharedConfig = Config()
                          ~~~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/__init__.py", line 13, in __init__
    self.storableConfig = DynamicConfig()
                          ~~~~~~~~~~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/dynamic.py", line 12, in __init__
    with open(DynamicConfig._getSettingsFile(), "r") as f:
              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/dynamic.py", line 34, in _getSettingsFile
    coreConfig = CoreConfig()
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/core.py", line 34, in __init__
    CoreConfig.checkDirectory(self.data_directory, "data_directory")
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3yapc147k4v73b9bwfllvr77qbhrnlxm-openwebrx-1.2.2/lib/python3.13/site-packages/owrx/config/core.py", line 43, in checkDirectory
    raise ConfigError(key, "{dir} doesn't exist".format(dir=dir))
owrx.config.error.ConfigError: Configuration Error (key: data_directory): /var/lib/openwebrx doesn't exist
```
