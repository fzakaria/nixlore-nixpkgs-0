From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages: refactor
Date: Mon, 16 Mar 2026 06:07:56 +0000
Message-ID: <500309.patch.fe90d5a666a4@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309/commits/fe90d5a666a4d649ddb35bf6d617bf5e98be777c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   3 +-
 .../dart/build-dart-application/default.nix   |   6 -
 pkgs/desktops/expidus/calculator/default.nix  |  58 --
 .../expidus/calculator/pubspec.lock.json      | 790 ---------------
 pkgs/desktops/expidus/default.nix             |  10 -
 .../desktops/expidus/file-manager/default.nix |  58 --
 .../expidus/file-manager/pubspec.lock.json    | 910 -----------------
 .../compilers/dart/source/default.nix         | 140 ++-
 .../compilers/flutter/all-artifacts.nix       |  79 ++
 .../flutter/artifacts/fetch-artifacts.nix     | 102 --
 .../flutter/artifacts/overrides/darwin.nix    |  14 -
 .../flutter/artifacts/overrides/linux.nix     |  12 -
 .../flutter/artifacts/prepare-artifacts.nix   |  30 -
 .../build-flutter-application.nix             |  47 +-
 pkgs/development/compilers/flutter/cipd.nix   |  37 +
 .../compilers/flutter/constants.nix           |  41 +
 .../development/compilers/flutter/default.nix | 171 +---
 .../compilers/flutter/engine/constants.nix    |  48 -
 .../compilers/flutter/engine/dart.nix         |  12 -
 .../compilers/flutter/engine/default.nix      | 371 +++++--
 .../compilers/flutter/engine/package.nix      | 390 --------
 .../flutter/engine/patches/git-revision.patch |  44 +
 .../flutter/engine/patches/no-vpython.patch   |  11 +
 .../flutter/engine/patches/not-in-git.patch   |  13 +
 .../engine/patches/shared-libcxx.patch        |  22 +
 .../engine/patches/unbundle-engine.patch      | 933 ++++++++++++++++++
 .../compilers/flutter/engine/source.nix       | 112 +--
 .../compilers/flutter/engine/tools.nix        | 103 --
 .../compilers/flutter/flutter-tools.nix       |  84 +-
 .../development/compilers/flutter/flutter.nix | 529 ++++++----
 .../compilers/flutter/host-artifacts.nix      | 302 ++++++
 .../flutter/patches/opt-in-analytics.patch    |  22 +
 ...touch-is-a-mouse-then-mouse-is-touch.patch |  18 +
 pkgs/development/compilers/flutter/scope.nix  | 105 ++
 .../compilers/flutter/sdk-symlink.nix         |  65 --
 pkgs/development/compilers/flutter/update.py  | 358 +++++++
 .../flutter/update/get-artifact-hashes.nix.in |  44 -
 .../flutter/update/get-dart-hashes.nix.in     |  22 -
 .../flutter/update/get-engine-hashes.nix.in   |  36 -
 .../update/get-engine-swiftshader.nix.in      |  10 -
 .../flutter/update/get-flutter.nix.in         |   7 -
 .../flutter/update/get-pubspec-lock.nix.in    |  40 -
 .../compilers/flutter/update/update.py        | 501 ----------
 .../compilers/flutter/versions/3_29/data.json | 142 +--
 .../versions/3_29/patches/no-cache.patch      |  51 +
 .../versions/3_29/patches/version.patch       | 126 +++
 .../compilers/flutter/versions/3_32/data.json | 142 +--
 .../versions/3_32/patches/no-cache.patch      |  51 +
 .../versions/3_32/patches/version.patch       | 131 +++
 .../compilers/flutter/versions/3_35/data.json | 142 +--
 .../3_35/patches/content-unaware-hash.patch   |  12 +
 .../versions/3_35/patches/no-cache.patch      |  51 +
 .../versions/3_35/patches/version.patch       | 131 +++
 .../compilers/flutter/versions/3_38/data.json | 142 +--
 .../3_38/patches/content-unaware-hash.patch   |  12 +
 .../versions/3_38/patches/no-cache.patch      |  51 +
 .../versions/3_38/patches/version.patch       | 131 +++
 .../compilers/flutter/versions/3_41/data.json | 143 +--
 .../3_41/patches/content-unaware-hash.patch   |  12 +
 .../versions/3_41/patches/no-cache.patch      |  51 +
 .../versions/3_41/patches/version.patch       | 131 +++
 .../development/compilers/flutter/wrapper.nix | 211 ----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |  19 +-
 64 files changed, 4154 insertions(+), 4439 deletions(-)
 delete mode 100644 pkgs/desktops/expidus/calculator/default.nix
 delete mode 100644 pkgs/desktops/expidus/calculator/pubspec.lock.json
 delete mode 100644 pkgs/desktops/expidus/default.nix
 delete mode 100644 pkgs/desktops/expidus/file-manager/default.nix
 delete mode 100644 pkgs/desktops/expidus/file-manager/pubspec.lock.json
 create mode 100644 pkgs/development/compilers/flutter/all-artifacts.nix
 delete mode 100644 pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
 delete mode 100644 pkgs/development/compilers/flutter/artifacts/overrides/darwin.nix
 delete mode 100644 pkgs/development/compilers/flutter/artifacts/overrides/linux.nix
 delete mode 100644 pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
 create mode 100644 pkgs/development/compilers/flutter/cipd.nix
 create mode 100644 pkgs/development/compilers/flutter/constants.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/constants.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/dart.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/package.nix
 create mode 100644 pkgs/development/compilers/flutter/engine/patches/git-revision.patch
 create mode 100644 pkgs/development/compilers/flutter/engine/patches/no-vpython.patch
 create mode 100644 pkgs/development/compilers/flutter/engine/patches/not-in-git.patch
 create mode 100644 pkgs/development/compilers/flutter/engine/patches/shared-libcxx.patch
 create mode 100644 pkgs/development/compilers/flutter/engine/patches/unbundle-engine.patch
 delete mode 100644 pkgs/development/compilers/flutter/engine/tools.nix
 create mode 100644 pkgs/development/compilers/flutter/host-artifacts.nix
 create mode 100644 pkgs/development/compilers/flutter/patches/opt-in-analytics.patch
 create mode 100644 pkgs/development/compilers/flutter/patches/pmos-if-touch-is-a-mouse-then-mouse-is-touch.patch
 create mode 100644 pkgs/development/compilers/flutter/scope.nix
 delete mode 100644 pkgs/development/compilers/flutter/sdk-symlink.nix
 create mode 100755 pkgs/development/compilers/flutter/update.py
 delete mode 100644 pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-flutter.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
 delete mode 100755 pkgs/development/compilers/flutter/update/update.py
 create mode 100644 pkgs/development/compilers/flutter/versions/3_29/patches/no-cache.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_29/patches/version.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_32/patches/no-cache.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_32/patches/version.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/content-unaware-hash.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/no-cache.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/version.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_38/patches/content-unaware-hash.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_38/patches/no-cache.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_38/patches/version.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_41/patches/content-unaware-hash.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_41/patches/no-cache.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_41/patches/version.patch
 delete mode 100644 pkgs/development/compilers/flutter/wrapper.nix

[nixlore: this patch is 332238 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/ci/OWNERS b/ci/OWNERS
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
diff --git a/pkgs/desktops/expidus/calculator/default.nix b/pkgs/desktops/expidus/calculator/default.nix
diff --git a/pkgs/desktops/expidus/calculator/pubspec.lock.json b/pkgs/desktops/expidus/calculator/pubspec.lock.json
diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
diff --git a/pkgs/desktops/expidus/file-manager/pubspec.lock.json b/pkgs/desktops/expidus/file-manager/pubspec.lock.json
diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
diff --git a/pkgs/development/compilers/flutter/all-artifacts.nix b/pkgs/development/compilers/flutter/all-artifacts.nix
diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
diff --git a/pkgs/development/compilers/flutter/artifacts/overrides/darwin.nix b/pkgs/development/compilers/flutter/artifacts/overrides/darwin.nix
diff --git a/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix b/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix
diff --git a/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
diff --git a/pkgs/development/compilers/flutter/cipd.nix b/pkgs/development/compilers/flutter/cipd.nix
diff --git a/pkgs/development/compilers/flutter/constants.nix b/pkgs/development/compilers/flutter/constants.nix
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
diff --git a/pkgs/development/compilers/flutter/engine/constants.nix b/pkgs/development/compilers/flutter/engine/constants.nix
diff --git a/pkgs/development/compilers/flutter/engine/dart.nix b/pkgs/development/compilers/flutter/engine/dart.nix
diff --git a/pkgs/development/compilers/flutter/engine/default.nix b/pkgs/development/compilers/flutter/engine/default.nix
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
diff --git a/pkgs/development/compilers/flutter/engine/patches/git-revision.patch b/pkgs/development/compilers/flutter/engine/patches/git-revision.patch
diff --git a/pkgs/development/compilers/flutter/engine/patches/no-vpython.patch b/pkgs/development/compilers/flutter/engine/patches/no-vpython.patch
diff --git a/pkgs/development/compilers/flutter/engine/patches/not-in-git.patch b/pkgs/development/compilers/flutter/engine/patches/not-in-git.patch
diff --git a/pkgs/development/compilers/flutter/engine/patches/shared-libcxx.patch b/pkgs/development/compilers/flutter/engine/patches/shared-libcxx.patch
diff --git a/pkgs/development/compilers/flutter/engine/patches/unbundle-engine.patch b/pkgs/development/compilers/flutter/engine/patches/unbundle-engine.patch
diff --git a/pkgs/development/compilers/flutter/engine/source.nix b/pkgs/development/compilers/flutter/engine/source.nix
diff --git a/pkgs/development/compilers/flutter/engine/tools.nix b/pkgs/development/compilers/flutter/engine/tools.nix
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
diff --git a/pkgs/development/compilers/flutter/host-artifacts.nix b/pkgs/development/compilers/flutter/host-artifacts.nix
diff --git a/pkgs/development/compilers/flutter/patches/opt-in-analytics.patch b/pkgs/development/compilers/flutter/patches/opt-in-analytics.patch
diff --git a/pkgs/development/compilers/flutter/patches/pmos-if-touch-is-a-mouse-then-mouse-is-touch.patch b/pkgs/development/compilers/flutter/patches/pmos-if-touch-is-a-mouse-then-mouse-is-touch.patch
diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
diff --git a/pkgs/development/compilers/flutter/sdk-symlink.nix b/pkgs/development/compilers/flutter/sdk-symlink.nix
diff --git a/pkgs/development/compilers/flutter/update.py b/pkgs/development/compilers/flutter/update.py
diff --git a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
diff --git a/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
diff --git a/pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in b/pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in
diff --git a/pkgs/development/compilers/flutter/update/get-flutter.nix.in b/pkgs/development/compilers/flutter/update/get-flutter.nix.in
diff --git a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
diff --git a/pkgs/development/compilers/flutter/versions/3_29/data.json b/pkgs/development/compilers/flutter/versions/3_29/data.json
diff --git a/pkgs/development/compilers/flutter/versions/3_29/patches/no-cache.patch b/pkgs/development/compilers/flutter/versions/3_29/patches/no-cache.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_29/patches/version.patch b/pkgs/development/compilers/flutter/versions/3_29/patches/version.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_32/data.json b/pkgs/development/compilers/flutter/versions/3_32/data.json
diff --git a/pkgs/development/compilers/flutter/versions/3_32/patches/no-cache.patch b/pkgs/development/compilers/flutter/versions/3_32/patches/no-cache.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_32/patches/version.patch b/pkgs/development/compilers/flutter/versions/3_32/patches/version.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_35/data.json b/pkgs/development/compilers/flutter/versions/3_35/data.json
diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/content-unaware-hash.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/content-unaware-hash.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/no-cache.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/no-cache.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/version.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/version.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
diff --git a/pkgs/development/compilers/flutter/versions/3_38/patches/content-unaware-hash.patch b/pkgs/development/compilers/flutter/versions/3_38/patches/content-unaware-hash.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_38/patches/no-cache.patch b/pkgs/development/compilers/flutter/versions/3_38/patches/no-cache.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_38/patches/version.patch b/pkgs/development/compilers/flutter/versions/3_38/patches/version.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_41/data.json b/pkgs/development/compilers/flutter/versions/3_41/data.json
diff --git a/pkgs/development/compilers/flutter/versions/3_41/patches/content-unaware-hash.patch b/pkgs/development/compilers/flutter/versions/3_41/patches/content-unaware-hash.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_41/patches/no-cache.patch b/pkgs/development/compilers/flutter/versions/3_41/patches/no-cache.patch
diff --git a/pkgs/development/compilers/flutter/versions/3_41/patches/version.patch b/pkgs/development/compilers/flutter/versions/3_41/patches/version.patch
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fe90d5a666a4d649ddb35bf6d617bf5e98be777c.patch
