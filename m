From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.*: move to by-name
Date: Sat, 19 Sep 2026 13:59:05 +0000
Message-ID: <564934.patch.ce68722dfd52@nixpkgs.nixlore.dev>
In-Reply-To: <564934@nixpkgs.nixlore.dev>
References: <564934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564934/commits/ce68722dfd524df58f126df6cbcf6349f3ed4e68
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |    7 +
 .../editors/jetbrains/default.nix             |   62 +-
 .../editors/jetbrains/ides/clion.nix          |  104 -
 .../editors/jetbrains/ides/datagrip.nix       |   69 -
 .../editors/jetbrains/ides/dataspell.nix      |   82 -
 .../editors/jetbrains/ides/gateway.nix        |   72 -
 .../editors/jetbrains/ides/goland.nix         |   87 -
 .../editors/jetbrains/ides/idea-oss.nix       |   87 -
 .../editors/jetbrains/ides/idea.nix           |   90 -
 .../editors/jetbrains/ides/mps.nix            |   66 -
 .../editors/jetbrains/ides/phpstorm.nix       |   71 -
 .../editors/jetbrains/ides/pycharm-oss.nix    |   88 -
 .../editors/jetbrains/ides/pycharm.nix        |   86 -
 .../editors/jetbrains/ides/rider.nix          |  123 -
 .../editors/jetbrains/ides/ruby-mine.nix      |   71 -
 .../editors/jetbrains/ides/rust-rover.nix     |   90 -
 .../editors/jetbrains/ides/webstorm.nix       |   74 -
 .../editors/jetbrains/plugins/tests.nix       |   24 +-
 pkgs/applications/editors/jetbrains/readme.md |   28 +-
 .../source/idea_maven_artefacts.json          | 7737 -----------------
 .../source/pycharm_maven_artefacts.json       | 7737 -----------------
 .../editors/jetbrains/updater/updateInfo.json |   22 +-
 pkgs/by-name/cl/clion/package.nix             |  104 +
 pkgs/by-name/da/datagrip/package.nix          |   69 +
 pkgs/by-name/da/dataspell/package.nix         |   82 +
 pkgs/by-name/go/goland/package.nix            |   87 +
 .../in/intellij-idea-oss/maven_artefacts.json | 7737 +++++++++++++++++
 pkgs/by-name/in/intellij-idea-oss/package.nix |   87 +
 pkgs/by-name/in/intellij-idea/package.nix     |   90 +
 pkgs/by-name/je/jetbrains-gateway/package.nix |   72 +
 pkgs/by-name/je/jetbrains-mps/package.nix     |   66 +
 pkgs/by-name/ph/phpstorm/package.nix          |   71 +
 .../py/pycharm-oss/maven_artefacts.json       | 7737 +++++++++++++++++
 pkgs/by-name/py/pycharm-oss/package.nix       |   88 +
 pkgs/by-name/py/pycharm/package.nix           |   86 +
 pkgs/by-name/ri/rider/package.nix             |  123 +
 pkgs/by-name/ru/ruby-mine/package.nix         |   71 +
 pkgs/by-name/ru/rust-rover/package.nix        |   90 +
 pkgs/by-name/we/webstorm/package.nix          |   74 +
 39 files changed, 16831 insertions(+), 16780 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/clion.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/datagrip.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/dataspell.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/gateway.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/goland.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/idea-oss.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/idea.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/mps.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/phpstorm.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/pycharm.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/rider.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/rust-rover.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/ides/webstorm.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
 delete mode 100644 pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
 create mode 100644 pkgs/by-name/cl/clion/package.nix
 create mode 100644 pkgs/by-name/da/datagrip/package.nix
 create mode 100644 pkgs/by-name/da/dataspell/package.nix
 create mode 100644 pkgs/by-name/go/goland/package.nix
 create mode 100644 pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
 create mode 100644 pkgs/by-name/in/intellij-idea-oss/package.nix
 create mode 100644 pkgs/by-name/in/intellij-idea/package.nix
 create mode 100644 pkgs/by-name/je/jetbrains-gateway/package.nix
 create mode 100644 pkgs/by-name/je/jetbrains-mps/package.nix
 create mode 100644 pkgs/by-name/ph/phpstorm/package.nix
 create mode 100644 pkgs/by-name/py/pycharm-oss/maven_artefacts.json
 create mode 100644 pkgs/by-name/py/pycharm-oss/package.nix
 create mode 100644 pkgs/by-name/py/pycharm/package.nix
 create mode 100644 pkgs/by-name/ri/rider/package.nix
 create mode 100644 pkgs/by-name/ru/ruby-mine/package.nix
 create mode 100644 pkgs/by-name/ru/rust-rover/package.nix
 create mode 100644 pkgs/by-name/we/webstorm/package.nix

[nixlore: this patch is 1851326 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/datagrip.nix b/pkgs/applications/editors/jetbrains/ides/datagrip.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/dataspell.nix b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/gateway.nix b/pkgs/applications/editors/jetbrains/ides/gateway.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/idea.nix b/pkgs/applications/editors/jetbrains/ides/idea.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/mps.nix b/pkgs/applications/editors/jetbrains/ides/mps.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix b/pkgs/applications/editors/jetbrains/ides/ruby-mine.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/webstorm.nix b/pkgs/applications/editors/jetbrains/ides/webstorm.nix
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/updater/updateInfo.json b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
diff --git a/pkgs/by-name/da/datagrip/package.nix b/pkgs/by-name/da/datagrip/package.nix
diff --git a/pkgs/by-name/da/dataspell/package.nix b/pkgs/by-name/da/dataspell/package.nix
diff --git a/pkgs/by-name/go/goland/package.nix b/pkgs/by-name/go/goland/package.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
diff --git a/pkgs/by-name/je/jetbrains-gateway/package.nix b/pkgs/by-name/je/jetbrains-gateway/package.nix
diff --git a/pkgs/by-name/je/jetbrains-mps/package.nix b/pkgs/by-name/je/jetbrains-mps/package.nix
diff --git a/pkgs/by-name/ph/phpstorm/package.nix b/pkgs/by-name/ph/phpstorm/package.nix
diff --git a/pkgs/by-name/py/pycharm-oss/maven_artefacts.json b/pkgs/by-name/py/pycharm-oss/maven_artefacts.json
diff --git a/pkgs/by-name/py/pycharm-oss/package.nix b/pkgs/by-name/py/pycharm-oss/package.nix
diff --git a/pkgs/by-name/py/pycharm/package.nix b/pkgs/by-name/py/pycharm/package.nix
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
diff --git a/pkgs/by-name/ru/ruby-mine/package.nix b/pkgs/by-name/ru/ruby-mine/package.nix
diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ce68722dfd524df58f126df6cbcf6349f3ed4e68.patch
