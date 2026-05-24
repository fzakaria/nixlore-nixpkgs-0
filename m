From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-notebook: fix build with pytest 9
Date: Sun, 24 May 2026 20:16:20 +0000
Message-ID: <523374.rc3295245072@nixpkgs.nixlore.dev>
In-Reply-To: <523374.patch.81a7ca2c6dfd@nixpkgs.nixlore.dev>
References: <523374@nixpkgs.nixlore.dev> <523374.patch.81a7ca2c6dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523374#discussion_r3295245072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch b/pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch
> @@ -0,0 +1,32 @@
> [...]
> +-def pytest_collect_file(path, parent):
> ++def pytest_collect_file(file_path, parent):
> +     """Collect Jupyter notebooks using the specified pytest hook."""
> +     kwargs, other_args = gather_config_options(parent.config)
> +     if other_args.get("nb_test_files", False) and any(
> +-        path.fnmatch(pat) for pat in other_args.get("nb_file_fnmatch", ["*.ipynb"])
> ++        fnmatch(file_path.name, pat)
> ++        for pat in other_args.get("nb_file_fnmatch", ["*.ipynb"])

Shouldn't this be on one line?

```suggestion
+        fnmatch(file_path.name, pat) for pat in other_args.get("nb_file_fnmatch", ["*.ipynb"])
```
