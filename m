From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hypothesis: fix build
Date: Fri, 10 Jul 2026 11:24:39 +0000
Message-ID: <540118.c4934796102@nixpkgs.nixlore.dev>
In-Reply-To: <540118@nixpkgs.nixlore.dev>
References: <540118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540118#issuecomment-4934796102
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change. If you were experimenting with different values for sourceRoot and cargoRoot, it might have cached the result at some point.

That does not explain the non-working pytest flags, however:
```
INTERNALERROR>   File "/nix/store/z3qxbhvmy6vw4mprdwcj3ykb30c3ggsq-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py", line 1611, in issue_config_time_warning
INTERNALERROR>     warnings.warn(warning, stacklevel=stacklevel)
INTERNALERROR>     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR> pytest.PytestConfigWarning: Unknown config option:  cache_dir
[...]
pytest.PytestCacheWarning: could not create cache path /nix/var/nix/builds/nix-30634-207173359/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/nix/var/nix/builds/nix-30634-207173359/source/pytest-cache-files-mwlm7_q
w'
```
