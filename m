From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Thu, 18 Sep 2025 05:50:53 +0000
Message-ID: <443954.patch.a4dd7db0dc40@nixpkgs.nixlore.dev>
In-Reply-To: <443954@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954/commits/a4dd7db0dc40f13289806c91c67a8bdd6f38ce96
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This commit should cause no rebuilds.**

# Moving Java overrides out of all-packages

All usages of this pattern have been moved to
'let ... in' blocks.

Patterns I searched for:
* `jdk =`
* `jdk_headless =`
* `jre =`
* `jfx =`

The `jing` alias has been moved to aliases.nix, so
update the usage of `jing` in `xmloscopy` to
`jing-trang`.

cassandra was ignored because that derivation
involves code generation.

I ignored grails, because jdk is set to null by
default by an override in all-packages.nix. That
package would need a slightly larger refactor to
deal with.

Packages with a *-native variant were ignored because
those would need to be refactored.

jetbrains was ignored because that might be a special case?

I ignored virtualbox, because I did not want
to touch the usages of the pattern for other
dependencies.
---
 .../editors/greenfoot/default.nix             |   66 -
 .../graphics/processing/default.nix           |  153 --
 .../processing/disable-revision-check.patch   |   13 -
 .../misc/ganttproject-bin/default.nix         |   66 -
 .../misc/gremlin-console/default.nix          |   38 -
 .../misc/gremlin-server/default.nix           |   40 -
 .../misc/keystore-explorer/default.nix        |   56 -
 pkgs/applications/misc/pattypan/default.nix   |   81 -
 .../networking/davmail/default.nix            |   76 -
 .../networking/soapui/default.nix             |   67 -
 pkgs/applications/office/jabref/default.nix   |  149 --
 pkgs/applications/office/jabref/deps.json     | 2143 -----------------
 .../science/biology/trimmomatic/default.nix   |   75 -
 .../science/misc/openrefine/default.nix       |  136 --
 .../science/misc/openrefine/update.sh         |   20 -
 .../ad/adoptopenjdk-icedtea-web/package.nix   |   91 +
 ...e-cargo-work-with-nix-build-on-linux.patch |   46 +
 pkgs/by-name/ba/ballerina/package.nix         |   59 +
 pkgs/by-name/da/davmail/package.nix           |   76 +
 pkgs/by-name/di/DisnixWebService/package.nix  |   78 +
 .../elasticmq-server-bin/elasticmq-test.nix   |   60 +
 .../el/elasticmq-server-bin/package.nix       |   55 +
 pkgs/by-name/en/envoy/package.nix             |    3 +-
 pkgs/by-name/ga/ganttproject-bin/package.nix  |   70 +
 pkgs/by-name/gr/greenfoot/package.nix         |   72 +
 pkgs/by-name/gr/gremlin-console/package.nix   |   40 +
 pkgs/by-name/gr/gremlin-server/package.nix    |   43 +
 pkgs/by-name/ja/jabref/deps.json              | 2143 +++++++++++++++++
 pkgs/by-name/ja/jabref/package.nix            |  154 ++
 ...cup-0.11b_beta20160615-build-xml-git.patch |   38 +
 pkgs/by-name/ja/javaCup/package.nix           |   59 +
 pkgs/by-name/ja/javacc/package.nix            |   70 +
 .../ji/jing-trang/no-git-during-build.patch   |   47 +
 pkgs/by-name/ji/jing-trang/package.nix        |   69 +
 pkgs/by-name/jp/jprofiler/package.nix         |  130 +
 pkgs/by-name/ke/keystore-explorer/package.nix |   58 +
 pkgs/by-name/li/libmatthew_java/package.nix   |   27 +
 pkgs/by-name/mc/mcaselector/package.nix       |   58 +
 .../op/openapi-generator-cli/example.nix      |   37 +
 .../op/openapi-generator-cli/package.nix      |   55 +
 pkgs/by-name/op/openrefine/package.nix        |  137 ++
 pkgs/by-name/op/openrefine/update.sh          |   20 +
 pkgs/by-name/pa/pattypan/package.nix          |   83 +
 .../processing/disable-revision-check.patch   |   13 +
 pkgs/by-name/pr/processing/package.nix        |  154 ++
 pkgs/by-name/sc/scalafix/package.nix          |   62 +
 pkgs/by-name/sl/slipstream/package.nix        |   56 +
 pkgs/by-name/so/soapui/package.nix            |   67 +
 pkgs/by-name/tr/trimmomatic/package.nix       |   85 +
 pkgs/by-name/xm/xmloscopy/package.nix         |    4 +-
 pkgs/by-name/yo/yourkit-java/package.nix      |    4 +-
 pkgs/development/compilers/abcl/default.nix   |    6 +-
 .../adoptopenjdk-icedtea-web/default.nix      |   89 -
 ...e-cargo-work-with-nix-build-on-linux.patch |   46 -
 .../compilers/ballerina/default.nix           |   58 -
 .../interpreters/clojure/default.nix          |    7 +-
 .../libraries/java/cup/default.nix            |   57 -
 ...cup-0.11b_beta20160615-build-xml-git.patch |   38 -
 .../java/libmatthew-java/default.nix          |   25 -
 .../tools/java/jprofiler/default.nix          |  129 -
 .../tools/parsing/javacc/default.nix          |   65 -
 pkgs/development/tools/scalafix/default.nix   |   59 -
 pkgs/servers/elasticmq-server-bin/default.nix |   52 -
 .../elasticmq-server-bin/elasticmq-test.nix   |   60 -
 .../games/minecraft/mcaselector/default.nix   |   54 -
 pkgs/tools/games/slipstream/default.nix       |   54 -
 .../openapi-generator-cli/default.nix         |   54 -
 .../openapi-generator-cli/example.nix         |   37 -
 .../disnix/DisnixWebService/default.nix       |   76 -
 pkgs/tools/text/xml/jing-trang/default.nix    |   67 -
 .../xml/jing-trang/no-git-during-build.patch  |   47 -
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |  140 +-
 73 files changed, 4332 insertions(+), 4391 deletions(-)
 delete mode 100644 pkgs/applications/editors/greenfoot/default.nix
 delete mode 100644 pkgs/applications/graphics/processing/default.nix
 delete mode 100644 pkgs/applications/graphics/processing/disable-revision-check.patch
 delete mode 100644 pkgs/applications/misc/ganttproject-bin/default.nix
 delete mode 100644 pkgs/applications/misc/gremlin-console/default.nix
 delete mode 100644 pkgs/applications/misc/gremlin-server/default.nix
 delete mode 100644 pkgs/applications/misc/keystore-explorer/default.nix
 delete mode 100644 pkgs/applications/misc/pattypan/default.nix
 delete mode 100644 pkgs/applications/networking/davmail/default.nix
 delete mode 100644 pkgs/applications/networking/soapui/default.nix
 delete mode 100644 pkgs/applications/office/jabref/default.nix
 delete mode 100644 pkgs/applications/office/jabref/deps.json
 delete mode 100644 pkgs/applications/science/biology/trimmomatic/default.nix
 delete mode 100644 pkgs/applications/science/misc/openrefine/default.nix
 delete mode 100755 pkgs/applications/science/misc/openrefine/update.sh
 create mode 100644 pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
 create mode 100644 pkgs/by-name/ad/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch
 create mode 100644 pkgs/by-name/ba/ballerina/package.nix
 create mode 100644 pkgs/by-name/da/davmail/package.nix
 create mode 100644 pkgs/by-name/di/DisnixWebService/package.nix
 create mode 100644 pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix
 create mode 100644 pkgs/by-name/el/elasticmq-server-bin/package.nix
 create mode 100644 pkgs/by-name/ga/ganttproject-bin/package.nix
 create mode 100644 pkgs/by-name/gr/greenfoot/package.nix
 create mode 100644 pkgs/by-name/gr/gremlin-console/package.nix
 create mode 100644 pkgs/by-name/gr/gremlin-server/package.nix
 create mode 100644 pkgs/by-name/ja/jabref/deps.json
 create mode 100644 pkgs/by-name/ja/jabref/package.nix
 create mode 100644 pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch
 create mode 100644 pkgs/by-name/ja/javaCup/package.nix
 create mode 100644 pkgs/by-name/ja/javacc/package.nix
 create mode 100644 pkgs/by-name/ji/jing-trang/no-git-during-build.patch
 create mode 100644 pkgs/by-name/ji/jing-trang/package.nix
 create mode 100644 pkgs/by-name/jp/jprofiler/package.nix
 create mode 100644 pkgs/by-name/ke/keystore-explorer/package.nix
 create mode 100644 pkgs/by-name/li/libmatthew_java/package.nix
 create mode 100644 pkgs/by-name/mc/mcaselector/package.nix
 create mode 100644 pkgs/by-name/op/openapi-generator-cli/example.nix
 create mode 100644 pkgs/by-name/op/openapi-generator-cli/package.nix
 create mode 100644 pkgs/by-name/op/openrefine/package.nix
 create mode 100755 pkgs/by-name/op/openrefine/update.sh
 create mode 100644 pkgs/by-name/pa/pattypan/package.nix
 create mode 100644 pkgs/by-name/pr/processing/disable-revision-check.patch
 create mode 100644 pkgs/by-name/pr/processing/package.nix
 create mode 100644 pkgs/by-name/sc/scalafix/package.nix
 create mode 100644 pkgs/by-name/sl/slipstream/package.nix
 create mode 100644 pkgs/by-name/so/soapui/package.nix
 create mode 100644 pkgs/by-name/tr/trimmomatic/package.nix
 delete mode 100644 pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix
 delete mode 100644 pkgs/development/compilers/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch
 delete mode 100644 pkgs/development/compilers/ballerina/default.nix
 delete mode 100644 pkgs/development/libraries/java/cup/default.nix
 delete mode 100644 pkgs/development/libraries/java/cup/javacup-0.11b_beta20160615-build-xml-git.patch
 delete mode 100644 pkgs/development/libraries/java/libmatthew-java/default.nix
 delete mode 100644 pkgs/development/tools/java/jprofiler/default.nix
 delete mode 100644 pkgs/development/tools/parsing/javacc/default.nix
 delete mode 100644 pkgs/development/tools/scalafix/default.nix
 delete mode 100644 pkgs/servers/elasticmq-server-bin/default.nix
 delete mode 100644 pkgs/servers/elasticmq-server-bin/elasticmq-test.nix
 delete mode 100644 pkgs/tools/games/minecraft/mcaselector/default.nix
 delete mode 100644 pkgs/tools/games/slipstream/default.nix
 delete mode 100644 pkgs/tools/networking/openapi-generator-cli/default.nix
 delete mode 100644 pkgs/tools/networking/openapi-generator-cli/example.nix
 delete mode 100644 pkgs/tools/package-management/disnix/DisnixWebService/default.nix
 delete mode 100644 pkgs/tools/text/xml/jing-trang/default.nix
 delete mode 100644 pkgs/tools/text/xml/jing-trang/no-git-during-build.patch

[nixlore: this patch is 344807 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
diff --git a/pkgs/applications/graphics/processing/disable-revision-check.patch b/pkgs/applications/graphics/processing/disable-revision-check.patch
diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
diff --git a/pkgs/applications/misc/gremlin-server/default.nix b/pkgs/applications/misc/gremlin-server/default.nix
diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
diff --git a/pkgs/applications/misc/pattypan/default.nix b/pkgs/applications/misc/pattypan/default.nix
diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
diff --git a/pkgs/applications/networking/soapui/default.nix b/pkgs/applications/networking/soapui/default.nix
diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
diff --git a/pkgs/applications/office/jabref/deps.json b/pkgs/applications/office/jabref/deps.json
diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
diff --git a/pkgs/applications/science/misc/openrefine/update.sh b/pkgs/applications/science/misc/openrefine/update.sh
diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch
diff --git a/pkgs/by-name/ba/ballerina/package.nix b/pkgs/by-name/ba/ballerina/package.nix
diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
diff --git a/pkgs/by-name/di/DisnixWebService/package.nix b/pkgs/by-name/di/DisnixWebService/package.nix
diff --git a/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix b/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix
diff --git a/pkgs/by-name/el/elasticmq-server-bin/package.nix b/pkgs/by-name/el/elasticmq-server-bin/package.nix
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
diff --git a/pkgs/by-name/ga/ganttproject-bin/package.nix b/pkgs/by-name/ga/ganttproject-bin/package.nix
diff --git a/pkgs/by-name/gr/greenfoot/package.nix b/pkgs/by-name/gr/greenfoot/package.nix
diff --git a/pkgs/by-name/gr/gremlin-console/package.nix b/pkgs/by-name/gr/gremlin-console/package.nix
diff --git a/pkgs/by-name/gr/gremlin-server/package.nix b/pkgs/by-name/gr/gremlin-server/package.nix
diff --git a/pkgs/by-name/ja/jabref/deps.json b/pkgs/by-name/ja/jabref/deps.json
diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
diff --git a/pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch b/pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch
diff --git a/pkgs/by-name/ja/javaCup/package.nix b/pkgs/by-name/ja/javaCup/package.nix
diff --git a/pkgs/by-name/ja/javacc/package.nix b/pkgs/by-name/ja/javacc/package.nix
diff --git a/pkgs/by-name/ji/jing-trang/no-git-during-build.patch b/pkgs/by-name/ji/jing-trang/no-git-during-build.patch
diff --git a/pkgs/by-name/ji/jing-trang/package.nix b/pkgs/by-name/ji/jing-trang/package.nix
diff --git a/pkgs/by-name/jp/jprofiler/package.nix b/pkgs/by-name/jp/jprofiler/package.nix
diff --git a/pkgs/by-name/ke/keystore-explorer/package.nix b/pkgs/by-name/ke/keystore-explorer/package.nix
diff --git a/pkgs/by-name/li/libmatthew_java/package.nix b/pkgs/by-name/li/libmatthew_java/package.nix
diff --git a/pkgs/by-name/mc/mcaselector/package.nix b/pkgs/by-name/mc/mcaselector/package.nix
diff --git a/pkgs/by-name/op/openapi-generator-cli/example.nix b/pkgs/by-name/op/openapi-generator-cli/example.nix
diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
diff --git a/pkgs/by-name/op/openrefine/update.sh b/pkgs/by-name/op/openrefine/update.sh
diff --git a/pkgs/by-name/pa/pattypan/package.nix b/pkgs/by-name/pa/pattypan/package.nix
diff --git a/pkgs/by-name/pr/processing/disable-revision-check.patch b/pkgs/by-name/pr/processing/disable-revision-check.patch
diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
diff --git a/pkgs/by-name/sc/scalafix/package.nix b/pkgs/by-name/sc/scalafix/package.nix
diff --git a/pkgs/by-name/sl/slipstream/package.nix b/pkgs/by-name/sl/slipstream/package.nix
diff --git a/pkgs/by-name/so/soapui/package.nix b/pkgs/by-name/so/soapui/package.nix
diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
diff --git a/pkgs/by-name/xm/xmloscopy/package.nix b/pkgs/by-name/xm/xmloscopy/package.nix
diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
diff --git a/pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix b/pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix
diff --git a/pkgs/development/compilers/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch b/pkgs/development/compilers/adoptopenjdk-icedtea-web/patches/0001-make-cargo-work-with-nix-build-on-linux.patch
diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
diff --git a/pkgs/development/libraries/java/cup/default.nix b/pkgs/development/libraries/java/cup/default.nix
diff --git a/pkgs/development/libraries/java/cup/javacup-0.11b_beta20160615-build-xml-git.patch b/pkgs/development/libraries/java/cup/javacup-0.11b_beta20160615-build-xml-git.patch
diff --git a/pkgs/development/libraries/java/libmatthew-java/default.nix b/pkgs/development/libraries/java/libmatthew-java/default.nix
diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
diff --git a/pkgs/development/tools/parsing/javacc/default.nix b/pkgs/development/tools/parsing/javacc/default.nix
diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
diff --git a/pkgs/servers/elasticmq-server-bin/default.nix b/pkgs/servers/elasticmq-server-bin/default.nix
diff --git a/pkgs/servers/elasticmq-server-bin/elasticmq-test.nix b/pkgs/servers/elasticmq-server-bin/elasticmq-test.nix
diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
diff --git a/pkgs/tools/networking/openapi-generator-cli/default.nix b/pkgs/tools/networking/openapi-generator-cli/default.nix
diff --git a/pkgs/tools/networking/openapi-generator-cli/example.nix b/pkgs/tools/networking/openapi-generator-cli/example.nix
diff --git a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
diff --git a/pkgs/tools/text/xml/jing-trang/default.nix b/pkgs/tools/text/xml/jing-trang/default.nix
diff --git a/pkgs/tools/text/xml/jing-trang/no-git-during-build.patch b/pkgs/tools/text/xml/jing-trang/no-git-during-build.patch
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a4dd7db0dc40f13289806c91c67a8bdd6f38ce96.patch
