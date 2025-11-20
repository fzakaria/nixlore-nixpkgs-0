From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.wagtail: admin static files missing when building from GitHub source
Date: Thu, 20 Nov 2025 12:37:58 +0000
Message-ID: <463463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463463
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After commit 6a2cb5059ac72716d95a4d73c3697106a6c4ea3d (PR #461519), the Wagtail package built from nixpkgs is missing all admin static files (CSS, JavaScript). This occurs because the package source was switched from PyPI to GitHub, but the necessary static asset compilation step is not performed during the Nix build process.

The missing static files make Wagtail completely unusable for both development and production environments, as the admin interface appears without any styling or JavaScript functionality, and `collectstatic` cannot find the required assets for deployment.

### Steps to reproduce

1. Update to nixpkgs revision containing commit 6a2cb5059ac72716d95a4d73c3697106a6c4ea3d or later
2. Create a shell environment with Wagtail:
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  packages = [ pkgs.python3.pkgs.wagtail ];
}
```
3. Enter the shell and check for static files:
```bash
nix develop
python -c "import wagtail; print(wagtail.__file__)"
ls -la $(python -c "import wagtail; print(wagtail.__path__[0])")/admin/static/wagtailadmin/css/
```
4. Observe that the `static/` directory does not exist
5. Alternatively, create a Django project with Wagtail and run:
```bash
python manage.py runserver
```
6. Check Django warnings about missing Wagtail admin CSS

### Expected behaviour

The Wagtail package should include all necessary static files (CSS, JavaScript, images) for the admin interface, just like the PyPI distribution does.

### Screenshots

_No response_

### Relevant log output
```console
# current:
$ nix develop
$ python -c "import wagtail; print(wagtail.__file__)"
/nix/store/fa3iyp7xm5qrmaj10x58ld26zk46kv9m-python3.13-wagtail-7.2/lib/python3.13/site-packages/wagtail/__init__.py

$ ls -la /nix/store/fa3iyp7xm5qrmaj10x58ld26zk46kv9m-python3.13-wagtail-7.2/lib/python3.13/site-packages/wagtail/admin/static/wagtailadmin/css/
ls: cannot access '/nix/store/fa3iyp7xm5qrmaj10x58ld26zk46kv9m-python3.13-wagtail-7.2/lib/python3.13/site-packages/wagtail/admin/static/wagtailadmin/css/': No such file or directory

$ python manage.py runserver
Performing system checks...

System check identified some issues:

WARNINGS:
?: (wagtailadmin.W001) CSS for the Wagtail admin is missing
        HINT: 
            Most likely you are running a development (non-packaged) copy of
            Wagtail and have not built the static assets

            File not found: /nix/store/fa3iyp7xm5qrmaj10x58ld26zk46kv9m-python3.13-wagtail-7.2/lib/python3.13/site-packages/wagtail/admin/static/wagtailadmin/css/core.css

# if fetchPypi:
python -c "import wagtail; print(wagtail.__file__)")"
/nix/store/6jdvxpankc4dpmqcis67kkd5hnisjy7m-python3.13-wagtail-7.2/lib/python3.13/site-packages/wagtail/__init__.py
$ ls -la $(python -c "import wagtail; print(wagtail.__path__[0])")/admin/static/wagtailadmin/css/
total 288
dr-xr-xr-x 3 root root   4096 Jan  1  1970 .
dr-xr-xr-x 5 root root   4096 Jan  1  1970 ..
-r--r--r-- 1 root root 280121 Jan  1  1970 core.css
-r--r--r-- 1 root root      0 Jan  1  1970 core.js
dr-xr-xr-x 2 root root   4096 Jan  1  1970 panels
```
### Additional context

The issue was introduced in commit 6a2cb5059ac72716d95a4d73c3697106a6c4ea3d (PR #461519) which switched the Wagtail source from PyPI to GitHub. The original code even contained a comment acknowledging this limitation:
```nix
# The GitHub source requires some assets to be compiled, which in turn
# requires fixing the upstream package lock. We need to use the PyPI release
# until https://github.com/wagtail/wagtail/pull/13136 gets merged.
```
However, the switch was made prematurely without implementing the static asset compilation step. The PyPI releases include pre-built static files, while the GitHub source requires running `npm`/`yarn` build processes which are not currently part of the Nix build.

**Temporary workaround** for users is to override the source back to PyPI:
```nix
wagtail-override = python.pkgs.wagtail.overridePythonAttrs (old: {
  src = python.pkgs.fetchPypi {
    pname = "wagtail";
    version = "7.2";
    hash = "sha256-ijnfkIvWSrAp4IvxkfR19UzJFPhKpB6a55tBv0HVXsM=";
  };
});
```
This affects all users of Wagtail in nixpkgs, making the package essentially broken until the static assets are properly included in the build.

When installing `python3.pkgs.wagtail` from `nixpkgs`, users should be able to:

1. **Development**: Run `python manage.py runserver` and access a fully functional Wagtail admin interface with proper styling and JavaScript features
2. **Production**: Run `python manage.py collectstatic` and have all Wagtail admin static files properly collected for deployment
3. **Package integrity**: Have the same file structure and content as the official PyPI package, including the `wagtail/admin/static/wagtailadmin/` directory with all necessary assets

The package should work out-of-the-box without requiring additional build steps or workarounds from users.

### System metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`
```
### Notify maintainers

@GaetanLepage

@sephii

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463463
