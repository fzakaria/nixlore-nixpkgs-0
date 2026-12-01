From: "Stefano Ponzi" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intellij-idea-oss: 2026.1.5.2 -> 2026.3.0.1 and pycharm-oss: 2026.1.5.2 -> 2026.3.0.2
Date: Tue, 01 Dec 2026 07:44:51 +0000
Message-ID: <595990.patch.30d82478f5a4@nixpkgs.nixlore.dev>
In-Reply-To: <595990@nixpkgs.nixlore.dev>
References: <595990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595990/commits/30d82478f5a487bb24acae38238a1016995f8af3
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/bump-jackson-core-in-source.patch |   21 +-
 .../patches/disable-sbom-generation.patch     |    4 +-
 .../jps-bootstrap-no-runtime-download.patch   |   10 +
 .../patches/move-secondary-java-classes.patch |  763 +++
 .../jetbrains/patches/no-download.patch       |  175 +-
 .../python-process-output-rpc-plugin.patch    |   33 -
 .../patches/restore-jps-compilation.patch     |  202 +
 .../editors/jetbrains/source/build.nix        |  103 +-
 .../editors/jetbrains/source/fix-jps-model.py |  136 +
 .../jetbrains_nix_updater/update_src.py       |    4 +-
 .../in/intellij-idea-oss/maven_artefacts.json | 5544 ++++++++---------
 pkgs/by-name/in/intellij-idea-oss/package.nix |    7 -
 .../in/intellij-idea-oss/source_args.json     |   18 +-
 .../py/pycharm-oss/maven_artefacts.json       | 5544 ++++++++---------
 pkgs/by-name/py/pycharm-oss/package.nix       |    6 -
 pkgs/by-name/py/pycharm-oss/source_args.json  |   18 +-
 16 files changed, 6540 insertions(+), 6048 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-bootstrap-no-runtime-download.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/move-secondary-java-classes.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/restore-jps-compilation.patch
 create mode 100644 pkgs/applications/editors/jetbrains/source/fix-jps-model.py

[nixlore: this patch is 1095834 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source.patch b/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch b/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-no-runtime-download.patch b/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-no-runtime-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/move-secondary-java-classes.patch b/pkgs/applications/editors/jetbrains/patches/move-secondary-java-classes.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch b/pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/restore-jps-compilation.patch b/pkgs/applications/editors/jetbrains/patches/restore-jps-compilation.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/fix-jps-model.py b/pkgs/applications/editors/jetbrains/source/fix-jps-model.py
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/source_args.json b/pkgs/by-name/in/intellij-idea-oss/source_args.json
diff --git a/pkgs/by-name/py/pycharm-oss/maven_artefacts.json b/pkgs/by-name/py/pycharm-oss/maven_artefacts.json
diff --git a/pkgs/by-name/py/pycharm-oss/package.nix b/pkgs/by-name/py/pycharm-oss/package.nix
diff --git a/pkgs/by-name/py/pycharm-oss/source_args.json b/pkgs/by-name/py/pycharm-oss/source_args.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/30d82478f5a487bb24acae38238a1016995f8af3.patch
