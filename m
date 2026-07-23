From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Thu, 23 Jul 2026 23:46:58 +0000
Message-ID: <539315.c5064644292@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-5064644292
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sagelib` failure looks unrelated so I think we're good:
```
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Traceback (most recent call last):
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 407, in from_name
       >     return next(iter(cls.discover(name=name)))
       > StopIteration
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     from importlib.metadata import version; import sys; print(version(sys.argv[1]))
       >                                                               ~~~~~~~^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 987, in version
       >     return distribution(distribution_name).version
       >            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 960, in distribution
       >     return Distribution.from_name(distribution_name)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 409, in from_name
       >     raise PackageNotFoundError(name)
       > importlib.metadata.PackageNotFoundError: No package metadata was found for sagelib
```
Anybody know why the GHA is timing out?
