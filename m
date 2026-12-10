From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nixos-rebuild: rename from nixos-rebuild-ng
Date: Thu, 10 Dec 2026 17:37:22 +0000
Message-ID: <600436.patch.8462797a8d9e@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8462797a8d9e71fc2bcd1489a50e50a06026dcb7
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |    4 +-
 nixos/modules/installer/tools/tools.nix       |    7 +-
 nixos/tests/installer.nix                     |    2 +-
 nixos/tests/os-prober.nix                     |    2 +-
 pkgs/by-name/ni/nixos-rebuild-ng/README.md    |   37 -
 .../ni/nixos-rebuild-ng/nixos-rebuild.8.scd   |  419 ----
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  |  118 -
 .../src/nixos_rebuild/__init__.py             |  477 ----
 .../src/nixos_rebuild/__main__.py             |    4 -
 .../src/nixos_rebuild/constants.py            |   10 -
 .../src/nixos_rebuild/elevate.py              |  418 ----
 .../src/nixos_rebuild/models.py               |  235 --
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  790 -------
 .../src/nixos_rebuild/process.py              |  322 ---
 .../src/nixos_rebuild/repl.nix.template       |   41 -
 .../src/nixos_rebuild/services.py             |  408 ----
 .../src/nixos_rebuild/tmpdir.py               |   86 -
 .../src/nixos_rebuild/utils.py                |  100 -
 .../ni/nixos-rebuild-ng/src/pyproject.toml    |   92 -
 .../ni/nixos-rebuild-ng/src/tests/__init__.py |    0
 .../ni/nixos-rebuild-ng/src/tests/helpers.py  |   16 -
 .../src/tests/test_elevate.py                 |  155 --
 .../nixos-rebuild-ng/src/tests/test_main.py   | 1937 -----------------
 .../nixos-rebuild-ng/src/tests/test_models.py |  265 ---
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 1123 ----------
 .../src/tests/test_process.py                 |  451 ----
 .../src/tests/test_services.py                |  252 ---
 .../nixos-rebuild-ng/src/tests/test_tmpdir.py |   59 -
 .../nixos-rebuild-ng/src/tests/test_utils.py  |   60 -
 .../ni/nixos-rebuild-ng/tests/repl.nix        |  162 --
 pkgs/by-name/ni/nixos-rebuild/README.md       |   37 +
 .../ni/nixos-rebuild/nixos-rebuild.8.scd      |  419 ++++
 pkgs/by-name/ni/nixos-rebuild/package.nix     |  118 +
 .../src/nixos_rebuild/__init__.py             |  477 ++++
 .../src/nixos_rebuild/__main__.py             |    4 +
 .../src/nixos_rebuild/constants.py            |   10 +
 .../src/nixos_rebuild/elevate.py              |  418 ++++
 .../nixos-rebuild/src/nixos_rebuild/models.py |  235 ++
 .../ni/nixos-rebuild/src/nixos_rebuild/nix.py |  790 +++++++
 .../src/nixos_rebuild/process.py              |  322 +++
 .../src/nixos_rebuild/repl.nix.template       |   41 +
 .../src/nixos_rebuild/services.py             |  408 ++++
 .../nixos-rebuild/src/nixos_rebuild/tmpdir.py |   86 +
 .../nixos-rebuild/src/nixos_rebuild/utils.py  |  100 +
 .../ni/nixos-rebuild/src/pyproject.toml       |   92 +
 .../ni/nixos-rebuild/src/tests/__init__.py    |    0
 .../ni/nixos-rebuild/src/tests/helpers.py     |   16 +
 .../nixos-rebuild/src/tests/test_elevate.py   |  155 ++
 .../ni/nixos-rebuild/src/tests/test_main.py   | 1937 +++++++++++++++++
 .../ni/nixos-rebuild/src/tests/test_models.py |  265 +++
 .../ni/nixos-rebuild/src/tests/test_nix.py    | 1123 ++++++++++
 .../nixos-rebuild/src/tests/test_process.py   |  451 ++++
 .../nixos-rebuild/src/tests/test_services.py  |  252 +++
 .../ni/nixos-rebuild/src/tests/test_tmpdir.py |   59 +
 .../ni/nixos-rebuild/src/tests/test_utils.py  |   60 +
 pkgs/by-name/ni/nixos-rebuild/tests/repl.nix  |  162 ++
 pkgs/tools/package-management/lix/default.nix |    4 +-
 pkgs/tools/package-management/nix/README.md   |    2 +-
 pkgs/top-level/aliases.nix                    |    2 +-
 59 files changed, 8048 insertions(+), 8049 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/README.md
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/package.nix
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/__init__.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_elevate.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_utils.py
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/README.md
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.8.scd
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/package.nix
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__main__.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/elevate.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/models.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/process.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/repl.nix.template
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/tmpdir.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/utils.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/pyproject.toml
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/helpers.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_elevate.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_models.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_process.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_tmpdir.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_utils.py
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/tests/repl.nix

[nixlore: this patch is 550970 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/ci/OWNERS b/ci/OWNERS
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/__init__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_elevate.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_utils.py
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix b/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
diff --git a/pkgs/by-name/ni/nixos-rebuild/README.md b/pkgs/by-name/ni/nixos-rebuild/README.md
diff --git a/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.8.scd
diff --git a/pkgs/by-name/ni/nixos-rebuild/package.nix b/pkgs/by-name/ni/nixos-rebuild/package.nix
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__main__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__main__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/elevate.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/models.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/process.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/repl.nix.template b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/repl.nix.template
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/tmpdir.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/utils.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild/src/pyproject.toml
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/__init__.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/helpers.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_elevate.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_elevate.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_models.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_process.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_tmpdir.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_utils.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_utils.py
diff --git a/pkgs/by-name/ni/nixos-rebuild/tests/repl.nix b/pkgs/by-name/ni/nixos-rebuild/tests/repl.nix
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8462797a8d9e71fc2bcd1489a50e50a06026dcb7.patch
