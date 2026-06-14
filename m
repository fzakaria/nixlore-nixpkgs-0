From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jetbrains.oss: switch to builds using bazel, bazel_8: rework buildPackage
Date: Sun, 14 Jun 2026 12:17:57 +0000
Message-ID: <531637.patch.93ebad76bcd6@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637/commits/93ebad76bcd640742e0885ac97cdadc0831e3cec
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a combination of various commits to get the JetBrains IDEs built from source using Bazel 8.
See https://github.com/theCapypara/nixpkgs/tree/jetbrains/oss-26.1

Co-Authored-By: Dmitry Ivankov <boltzmannrain@gmail.com>
---
 .../editors/jetbrains/ides/idea-oss.nix       |   47 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |   47 +-
 .../editors/jetbrains/patches/bash.patch      |   14 +
 .../editors/jetbrains/patches/bazel.patch     |   69 +
 .../editors/jetbrains/patches/cc.patch        |   14 +
 .../jetbrains/patches/cc_wrapper.patch        |   11 +
 .../jetbrains/patches/kotlinc-path.patch      |   29 -
 .../editors/jetbrains/patches/module.patch    |  117 +
 .../jetbrains/patches/no-download.patch       |   16 +-
 .../jetbrains/patches/rules_java_stub.patch   |   48 +
 .../editors/jetbrains/source/bazel.nix        |   42 +
 .../editors/jetbrains/source/build.nix        |  380 +-
 .../source/idea_maven_artefacts.json          | 8107 -----------------
 .../editors/jetbrains/source/jps_repo.nix     |   26 -
 .../source/pycharm_maven_artefacts.json       | 8107 -----------------
 .../ba/bazel_8/build-support/bazelPackage.nix |  154 +-
 pkgs/by-name/ba/bazel_8/examples.nix          |   56 +-
 17 files changed, 730 insertions(+), 16554 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bash.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bazel.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/cc.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/module.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
 create mode 100644 pkgs/applications/editors/jetbrains/source/bazel.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
 delete mode 100644 pkgs/applications/editors/jetbrains/source/jps_repo.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

[nixlore: this patch is 973437 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/patches/bash.patch b/pkgs/applications/editors/jetbrains/patches/bash.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/bazel.patch b/pkgs/applications/editors/jetbrains/patches/bazel.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/cc.patch b/pkgs/applications/editors/jetbrains/patches/cc.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch b/pkgs/applications/editors/jetbrains/patches/cc_wrapper.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch b/pkgs/applications/editors/jetbrains/patches/kotlinc-path.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/module.patch b/pkgs/applications/editors/jetbrains/patches/module.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch b/pkgs/applications/editors/jetbrains/patches/rules_java_stub.patch
diff --git a/pkgs/applications/editors/jetbrains/source/bazel.nix b/pkgs/applications/editors/jetbrains/source/bazel.nix
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/jps_repo.nix b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
diff --git a/pkgs/by-name/ba/bazel_8/examples.nix b/pkgs/by-name/ba/bazel_8/examples.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/93ebad76bcd640742e0885ac97cdadc0831e3cec.patch
