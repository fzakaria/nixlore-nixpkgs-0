From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elmPackages: add tests for elm compiler and related tooling
Date: Wed, 11 Nov 2026 02:27:51 +0000
Message-ID: <586525.patch.39c274b73cf6@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525/commits/39c274b73cf606792ff90da446f0759b389057a3
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this verifies that the fetchElmDeps mechanism and the elm compiler
work together correctly to build a trivial application.  it also
confirms that most of the other tooling in elmPackages works as
expected.

Assisted-by: Claude:sonnet-5
---
 .../elm/packages/ghc9_6/elm/default.nix       |     5 +
 .../compilers/elm/test-project/.gitignore     |     2 +
 .../compilers/elm/test-project/README.md      |     5 +
 .../compilers/elm/test-project/default.nix    |   187 +
 .../elm/test-project/elm-application.json     |     8 +
 .../compilers/elm/test-project/elm.json       |    30 +
 .../compilers/elm/test-project/lsp-test.py    |   115 +
 .../elm/test-project/nix/.editorconfig        |     3 +
 .../elm/test-project/nix/elm-srcs.nix         |    61 +
 .../2.13.4/elm-parser/elm-syntax-v7.3.9.js    | 13937 +++
 .../8cc4413b52d2480b4dd0532f61c850df.js       | 75403 ++++++++++++++++
 .../elm/test-project/nix/registry.dat         |   Bin 0 -> 148886 bytes
 .../elm/test-project/nix/versions.dat         |   Bin 0 -> 338845 bytes
 .../elm/test-project/review/elm.json          |    41 +
 .../test-project/review/src/ReviewConfig.elm  |    58 +
 .../compilers/elm/test-project/src/Main.elm   |     7 +
 .../elm/test-project/src/MainText.elm         |     9 +
 .../elm/test-project/tests/Example.elm        |    35 +
 18 files changed, 89906 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/test-project/.gitignore
 create mode 100644 pkgs/development/compilers/elm/test-project/README.md
 create mode 100644 pkgs/development/compilers/elm/test-project/default.nix
 create mode 100644 pkgs/development/compilers/elm/test-project/elm-application.json
 create mode 100644 pkgs/development/compilers/elm/test-project/elm.json
 create mode 100644 pkgs/development/compilers/elm/test-project/lsp-test.py
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/.editorconfig
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/elm-srcs.nix
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/elm-parser/elm-syntax-v7.3.9.js
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/registry.dat
 create mode 100644 pkgs/development/compilers/elm/test-project/nix/versions.dat
 create mode 100644 pkgs/development/compilers/elm/test-project/review/elm.json
 create mode 100644 pkgs/development/compilers/elm/test-project/review/src/ReviewConfig.elm
 create mode 100644 pkgs/development/compilers/elm/test-project/src/Main.elm
 create mode 100644 pkgs/development/compilers/elm/test-project/src/MainText.elm
 create mode 100644 pkgs/development/compilers/elm/test-project/tests/Example.elm

[nixlore: this patch is 3518252 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/elm/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/elm/default.nix
diff --git a/pkgs/development/compilers/elm/test-project/.gitignore b/pkgs/development/compilers/elm/test-project/.gitignore
diff --git a/pkgs/development/compilers/elm/test-project/README.md b/pkgs/development/compilers/elm/test-project/README.md
diff --git a/pkgs/development/compilers/elm/test-project/default.nix b/pkgs/development/compilers/elm/test-project/default.nix
diff --git a/pkgs/development/compilers/elm/test-project/elm-application.json b/pkgs/development/compilers/elm/test-project/elm-application.json
diff --git a/pkgs/development/compilers/elm/test-project/elm.json b/pkgs/development/compilers/elm/test-project/elm.json
diff --git a/pkgs/development/compilers/elm/test-project/lsp-test.py b/pkgs/development/compilers/elm/test-project/lsp-test.py
diff --git a/pkgs/development/compilers/elm/test-project/nix/.editorconfig b/pkgs/development/compilers/elm/test-project/nix/.editorconfig
diff --git a/pkgs/development/compilers/elm/test-project/nix/elm-srcs.nix b/pkgs/development/compilers/elm/test-project/nix/elm-srcs.nix
diff --git a/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/elm-parser/elm-syntax-v7.3.9.js b/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/elm-parser/elm-syntax-v7.3.9.js
diff --git a/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js b/pkgs/development/compilers/elm/test-project/nix/elm-stuff/generated-code/jfmengels/elm-review/cli/2.13.4/review-applications/8cc4413b52d2480b4dd0532f61c850df.js
diff --git a/pkgs/development/compilers/elm/test-project/nix/registry.dat b/pkgs/development/compilers/elm/test-project/nix/registry.dat
diff --git a/pkgs/development/compilers/elm/test-project/nix/versions.dat b/pkgs/development/compilers/elm/test-project/nix/versions.dat
diff --git a/pkgs/development/compilers/elm/test-project/review/elm.json b/pkgs/development/compilers/elm/test-project/review/elm.json
diff --git a/pkgs/development/compilers/elm/test-project/review/src/ReviewConfig.elm b/pkgs/development/compilers/elm/test-project/review/src/ReviewConfig.elm
diff --git a/pkgs/development/compilers/elm/test-project/src/Main.elm b/pkgs/development/compilers/elm/test-project/src/Main.elm
diff --git a/pkgs/development/compilers/elm/test-project/src/MainText.elm b/pkgs/development/compilers/elm/test-project/src/MainText.elm
diff --git a/pkgs/development/compilers/elm/test-project/tests/Example.elm b/pkgs/development/compilers/elm/test-project/tests/Example.elm

The whole patch: https://github.com/NixOS/nixpkgs/commit/39c274b73cf606792ff90da446f0759b389057a3.patch
