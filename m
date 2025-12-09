From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Tue, 09 Dec 2025 20:05:42 +0000
Message-ID: <445841.c3634051726@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3634051726
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it should definitely not be in build-system.

Agreed, `pip` is removed now.

> I checked the upstream repo and can't find import pip or from pip import, so if you're sure it's used you could add it to the wrapper using makeWrapperArgs. But make sure to link to the code where it's being used.

Project's invoking `pip` [here](https://github.com/snowflakedb/snowflake-cli/blob/1caafee58fd1a8ae6d8788c33b86f637c263a29e/src/snowflake/cli/_plugins/snowpark/package_utils.py#L223) (`python -m pip <do stuff>` pattern). If `pip` is missing in `dependencies`, `snow snowpark build` command fails with "No module named pip".

I added `pip` back with `makeWrapperArgs`:
```
  # Add `pip` as a runtime dependency.
  # Upstream code is using `pip` as a python module in some Snowpark-related
  # plugins, when there is a need to build a dependency closure from packages
  # on PyPi
  # Example:
  # https://github.com/snowflakedb/snowflake-cli/blob/1caafee58fd1a8ae6d8788c33b86f637c263a29e/src/snowflake/cli/_plugins/snowpark/package_utils.py#L223
  makeWrapperArgs = [
    "--prefix PYTHONPATH : ${python3Packages.python.pkgs.makePythonPath [ python3Packages.pip ]}"
```
Manually tested the package and same `build` command works now.

It does feel a bit odd to remove `pip` from dependencies and then manually add it back. Does `pip` really not belong in `dependencies` in this case?
