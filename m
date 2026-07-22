From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starsessions: 2.2.1 -> .2.2.0
Date: Wed, 22 Jul 2026 23:52:43 +0000
Message-ID: <517582.c5052803067@nixpkgs.nixlore.dev>
In-Reply-To: <517582@nixpkgs.nixlore.dev>
References: <517582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517582#issuecomment-5052803067
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol This broke the package
```
Running phase: pythonMetadataCheckPhase
@nix {"action":"setPhase","phase":"pythonMetadataCheckPhase"}
Executing pythonMetadataCheckPhase
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    from packaging.version import Version; from sys import argv; Version(argv[1]); Ve
rsion(argv[2])
                                                                 ~~~~~~~^^^^^^^^^
  File "/nix/store/a2bmmy01vwimbqva77bvhvi4b94d66sz-python3.14-packaging-26.2/lib/pyt
hon3.14/site-packages/packaging/version.py", line 422, in __init__
    raise InvalidVersion(f"Invalid version: {version!r}") from None
packaging.version.InvalidVersion: Invalid version: '.2.2.0'

```
Regardless, it also downgraded the version for no reason.

Revert here: https://github.com/NixOS/nixpkgs/pull/544718
