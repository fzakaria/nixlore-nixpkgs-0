From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] jetbrains.*: move to by-name
Date: Tue, 11 Aug 2026 06:53:52 +0000
Message-ID: <551369.patch.78844646bdb3@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/78844646bdb3a5cf3f6622d83430b85f7dc1928e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |    2 +
 .../editors/jetbrains/default.nix             |   65 +-
 .../editors/jetbrains/ides/clion.nix          |   96 -
 .../editors/jetbrains/ides/datagrip.nix       |   62 -
 .../editors/jetbrains/ides/dataspell.nix      |   74 -
 .../editors/jetbrains/ides/gateway.nix        |   64 -
 .../editors/jetbrains/ides/goland.nix         |   79 -
 .../editors/jetbrains/ides/idea-oss.nix       |   82 -
 .../editors/jetbrains/ides/idea.nix           |   80 -
 .../editors/jetbrains/ides/mps.nix            |   59 -
 .../editors/jetbrains/ides/phpstorm.nix       |   63 -
 .../editors/jetbrains/ides/pycharm-oss.nix    |   75 -
 .../editors/jetbrains/ides/pycharm.nix        |   98 -
 .../editors/jetbrains/ides/rider.nix          |  108 -
 .../editors/jetbrains/ides/ruby-mine.nix      |   63 -
 .../editors/jetbrains/ides/rust-rover.nix     |   78 -
 .../editors/jetbrains/ides/webstorm.nix       |   66 -
 .../editors/jetbrains/plugins/tests.nix       |   20 +-
 pkgs/applications/editors/jetbrains/readme.md |   28 +-
 .../source/idea_maven_artefacts.json          | 7737 -----------------
 .../source/pycharm_maven_artefacts.json       | 7737 -----------------
 .../editors/jetbrains/updater/updateInfo.json |   18 +-
 pkgs/by-name/cl/clion/package.nix             |   96 +
 pkgs/by-name/da/datagrip/package.nix          |   62 +
 pkgs/by-name/da/dataspell/package.nix         |   74 +
 pkgs/by-name/go/goland/package.nix            |   79 +
 pkgs/by-name/id/idea-oss/maven_artefacts.json | 7737 +++++++++++++++++
 pkgs/by-name/id/idea-oss/package.nix          |   82 +
 pkgs/by-name/id/idea/package.nix              |   80 +
 pkgs/by-name/je/jetbrains-gateway/package.nix |   64 +
 pkgs/by-name/je/jetbrains-mps/package.nix     |   59 +
 pkgs/by-name/ph/phpstorm/package.nix          |   63 +
 .../py/pycharm-oss/maven_artefacts.json       | 7737 +++++++++++++++++
 pkgs/by-name/py/pycharm-oss/package.nix       |   76 +
 pkgs/by-name/py/pycharm/package.nix           |   98 +
 pkgs/by-name/ri/rider/package.nix             |  108 +
 pkgs/by-name/ru/ruby-mine/package.nix         |   63 +
 pkgs/by-name/ru/rust-rover/package.nix        |   78 +
 pkgs/by-name/we/webstorm/package.nix          |   66 +
 39 files changed, 16712 insertions(+), 16664 deletions(-)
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
 create mode 100644 pkgs/by-name/id/idea-oss/maven_artefacts.json
 create mode 100644 pkgs/by-name/id/idea-oss/package.nix
 create mode 100644 pkgs/by-name/id/idea/package.nix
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

[nixlore: this patch is 1843429 bytes, so its hunks are left out. The file headers below are complete.]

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
diff --git a/pkgs/by-name/id/idea-oss/maven_artefacts.json b/pkgs/by-name/id/idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/id/idea-oss/package.nix b/pkgs/by-name/id/idea-oss/package.nix
diff --git a/pkgs/by-name/id/idea/package.nix b/pkgs/by-name/id/idea/package.nix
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/78844646bdb3a5cf3f6622d83430b85f7dc1928e.patch
