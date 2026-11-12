From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 15:19:25 +0000
Message-ID: <586824.rc4552361977@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4551738213@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4551738213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4552361977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -82,18 +89,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    datalab-capsule
>      fastapi
>      guidata
> +    jedi
>      numpy
>      packaging
>      pandas
> +    pip

For reference, here's @claude analysis of upstream's `pip` usage:

> ## What pip is for in DataLab
>
> Checked upstream at `v1.4.0-11-g3c4de99`.
>
> `pip >= 22.2` is a runtime dependency used by exactly one module: `datalab/plugins/dependencies.py`, which installs **additional dependencies for plugins** offline. Its docstring sums up the design: *"pip runs only in a child process. Resolution sees the host's installed metadata; installation writes an approved, hashed graph into a new directory."*
>
> `_pip()` (`dependencies.py:129`) writes a `pip-request.json` and spawns `sys.executable -I -c <bootstrap>`, which re-enters the module as `__main__` and calls `runpy.run_module("pip", run_name="__main__")`. pip is therefore never imported into the application process, only run as a CLI in a child process.
>
> There are three call sites, all passing `--isolated --disable-pip-version-check --no-input`:
>
> - `plan_dependencies()` — `pip install --dry-run --report report.json --no-index --find-links <dir> --no-cache-dir --constraint …`, resolving a plugin's missing requirements against wheels in a local `dependencies/` folder, with the installed distributions pinned as constraints so the host environment cannot change.
> - `install_dependencies()` — `pip install --no-index --no-cache-dir --no-deps --require-hashes --target <dir> --requirement …`, unpacking the approved SHA-256-pinned wheels into a private directory added to `sys.path` rather than into site-packages.
> - `download_dependencies()` — `pip install --dry-run --report …` followed by `pip download --no-deps --require-hashes --dest …`, used by `datalab/plugins/catalogtool.py` to populate a local plugin catalog, and the only path that may reach an index.
>
> The callers are `datalab/plugins/store.py:368` and `:468` (the plugin install flow) and `catalogtool.py:174` (the `datalab-plugin catalog` command). Every other occurrence of "pip" in the tree is a docstring, an error hint
(`gui/main.py:834`, `webapi/__init__.py:86`), CI YAML, or generated plugin-template
text.

In general, Nix & NixOS doesn't play well with imperative `pip` installations, so hence I wonder it will be slightly better to not add `pip` and use `pythonRemoveDeps` for it. Since I don't use this package, I'll defer to you and maybe other users of it to encounter problems, raise them, and think of a solution with/out `pip` in the `dependencies`.
