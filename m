From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchPypi occasinally downloads package-source from deprecated pypi.io and should try undersocres and dashes in pname
Date: Fri, 20 Mar 2026 10:40:11 +0000
Message-ID: <501578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501578
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few issues like e.g.:
- https://github.com/NixOS/nixpkgs/issues/369009 
- https://github.com/NixOS/nixpkgs/pull/501471#issuecomment-4094563604

Where:

1. `fetchPypi` tries to download from pypi.io, which is not [officially supported](https://github.com/pypi/warehouse/issues/2184). The official sanctioned domains are pyio.org and files.pythonhosted.org.
2. the urls to download from give a 404, because it is inconsitent between package verisions where the package name is normalized or not, especially whether there's and underscore `_` or `-` used as a separated, e.g. the `pname` part is `devpi-client` for `v7.2.0`, but `devpi_client` for `v7.2.1`.

Problem `1.` might be an upstream problem for what ever fetchPypi uses under the hood, because pypi.io is not explicitly mentioned in [its source](https://github.com/NixOS/nixpkgs/blob/8782ca90fbe694361313f528b0761a7c20475a63/pkgs/build-support/fetchpypi/default.nix#L34).

Problem `2.` is often left for the package maintainers to be figured out, which I find inferior to just trying both, underscores and dashes in `pname` for the download URL. Functionally, PyPI does not allow upload of a disctinct package if they names only differ by dash vs. underscore, so we wouldn't expose ourself to name typo attacks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501578
