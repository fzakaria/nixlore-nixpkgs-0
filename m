From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/38] python3Packages.plotly: fix test collection with pytest 9
Date: Wed, 06 May 2026 22:22:56 +0000
Message-ID: <517462.patch.46c0676ae274@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/46c0676ae274ebff4b266494679daa0346872ada
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest_ignore_collect` takes only `collection_path` starting with
pytest 9 [1]. Most of the paths referenced in `plotly/conftest.py`
don't exist anymore and wouldn't be collected anyway, so we can just
remove the file.

Upstream PR: https://github.com/plotly/plotly.py/pull/5521

[1] https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
---
 pkgs/development/python-modules/plotly/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 9dd75f482830..ec0a17f33fe9 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -52,6 +52,14 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail '"hatch", ' "" \
       --replace-fail "jupyter_packaging~=0.10.0" jupyter_packaging
+
+    # `pytest_ignore_collect` takes only `collection_path` starting with
+    # pytest 9. Most of the paths referenced in `plotly/conftest.py`
+    # don't exist anymore and wouldn't be collected anyway, so we can just
+    # remove the file.
+    # https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
+    # Upstream PR: https://github.com/plotly/plotly.py/pull/5521
+    rm plotly/conftest.py
   '';
 
   env.SKIP_NPM = true;
