From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] phpExtensions.xdebug: 3.4.4 -> 3.4.5
Date: Fri, 26 Sep 2025 09:32:11 +0000
Message-ID: <446288.patch.d83444027511@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/d83444027511ec30b278714ed5779fa886b9d864
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md          |    2 -
 nixos/doc/manual/redirects.json               |    6 -
 .../manual/release-notes/rl-2511.section.md   |    7 -
 nixos/modules/module-list.nix                 |    2 +
 .../services/web-apps/dependency-track.nix    |    8 +-
 .../services/web-apps/lasuite-docs.nix        |    8 +-
 nixos/tests/dependency-track.nix              |    5 -
 nixos/tests/paisa.nix                         |   21 +-
 .../editors/android-studio/default.nix        |    4 +-
 pkgs/applications/editors/vscode/vscodium.nix |   12 +-
 pkgs/applications/misc/redshift/575.patch     |   51 +
 pkgs/applications/misc/redshift/default.nix   |    5 +
 .../science/logic/coq/default.nix             |    6 +-
 .../write-darwin-bundle.nix                   |    2 +-
 .../an/angular-language-server/package.nix    |    4 +-
 pkgs/by-name/ap/apple-sdk/common/plists.nix   |   18 +-
 pkgs/by-name/aq/aquamarine/package.nix        |    4 +-
 pkgs/by-name/ar/arkade/package.nix            |    4 +-
 pkgs/by-name/bl/blade-formatter/package.nix   |    6 +-
 pkgs/by-name/ca/cargo-xwin/package.nix        |    6 +-
 pkgs/by-name/ca/caribou/package.nix           |    2 -
 .../cf/cfn-changeset-viewer/package.nix       |    4 +-
 pkgs/by-name/cl/claude-code/package-lock.json |    8 +-
 pkgs/by-name/cl/claude-code/package.nix       |    6 +-
 pkgs/by-name/fa/fastfetch/package.nix         |    4 +-
 pkgs/by-name/fl/flyctl/package.nix            |    6 +-
 pkgs/by-name/fo/foot/package.nix              |    4 +-
 pkgs/by-name/fo/forgejo-runner/package.nix    |   25 +-
 pkgs/by-name/fo/forgejo/package.nix           |   12 +-
 pkgs/by-name/ga/galculator/package.nix        |    1 -
 pkgs/by-name/go/golangci-lint/package.nix     |    6 +-
 pkgs/by-name/hi/hifile/package.nix            |    4 +-
 .../by-name/in/intel-media-driver/package.nix |    4 +-
 pkgs/by-name/jo/josm/package.nix              |    9 +-
 .../environment_variables.patch               |   43 +
 .../package.nix                               |   52 +-
 .../la/lasuite-docs-frontend/package.nix      |   45 +-
 .../lasuite-docs/environment_variables.patch  |  109 +
 pkgs/by-name/la/lasuite-docs/package.nix      |   17 +-
 .../li/libguestfs-appliance/package.nix       |    4 +-
 pkgs/by-name/li/libguestfs/package.nix        |   16 +-
 pkgs/by-name/ls/lsof/package.nix              |    4 +-
 pkgs/by-name/nc/ncrack/package.nix            |   10 -
 pkgs/by-name/os/osv-scanner/package.nix       |    6 +-
 pkgs/by-name/pb/pbm/package.nix               |    4 +-
 pkgs/by-name/pr/project-lemonlime/package.nix |    2 +-
 pkgs/by-name/pr/proxyauth/package.nix         |    6 +-
 pkgs/by-name/ra/railway/package.nix           |    6 +-
 pkgs/by-name/re/redmine/Gemfile               |    7 +-
 pkgs/by-name/re/redmine/Gemfile.lock          |   21 +-
 pkgs/by-name/re/redmine/gemset.nix            |   43 +-
 pkgs/by-name/tp/tpnote/package.nix            |    6 +-
 pkgs/by-name/ty/typescript/package-lock.json  | 5459 ++++++++++++++++-
 pkgs/by-name/ty/typescript/package.nix        |   19 +-
 pkgs/by-name/ty/typescript/update.bash        |   17 +-
 pkgs/by-name/un/unifi/package.nix             |    4 +-
 pkgs/by-name/uv/uv/package.nix                |    6 +-
 pkgs/by-name/xm/xmlcopyeditor/package.nix     |   14 +-
 .../ze/zed-discord-presence/package.nix       |    6 +-
 pkgs/by-name/ze/zed-editor/package.nix        |    6 +-
 .../beam-modules/elixir-ls/default.nix        |   69 +-
 .../coq-modules/bignums/default.nix           |  123 +-
 .../coq-modules/coq-elpi/default.nix          |   52 +-
 .../coq-modules/hierarchy-builder/default.nix |   67 +-
 .../coq-modules/parseque/default.nix          |   84 +-
 .../coq-modules/stdlib/default.nix            |   99 +-
 .../development/coq-modules/trakt/default.nix |    6 +-
 pkgs/development/interpreters/elixir/1.17.nix |    1 -
 .../interpreters/elixir/generic-builder.nix   |   32 +-
 .../php-packages/xdebug/default.nix           |    4 +-
 .../langgraph-checkpoint-postgres/default.nix |    5 +-
 pkgs/development/python-modules/numpy/2.nix   |    2 +-
 .../python-modules/pgvector/default.nix       |    4 -
 .../python-modules/trimesh/default.nix        |    4 +-
 .../rocq-modules/parseque/default.nix         |    1 +
 .../tools/misc/automake/automake-1.15.x.nix   |   52 +
 .../help2man-SOURCE_DATE_EPOCH-support.patch  |   41 +
 pkgs/servers/sql/postgresql/18.nix            |    6 +-
 pkgs/top-level/all-packages.nix               |   37 +-
 pkgs/top-level/coq-packages.nix               |   42 +-
 pkgs/top-level/python-packages.nix            |    2 -
 81 files changed, 6363 insertions(+), 578 deletions(-)
 create mode 100644 pkgs/applications/misc/redshift/575.patch
 create mode 100644 pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch
 create mode 100644 pkgs/by-name/la/lasuite-docs/environment_variables.patch
 create mode 100644 pkgs/development/tools/misc/automake/automake-1.15.x.nix
 create mode 100644 pkgs/development/tools/misc/automake/help2man-SOURCE_DATE_EPOCH-support.patch

[nixlore: this patch is 339092 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
diff --git a/nixos/tests/dependency-track.nix b/nixos/tests/dependency-track.nix
diff --git a/nixos/tests/paisa.nix b/nixos/tests/paisa.nix
diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
diff --git a/pkgs/applications/misc/redshift/575.patch b/pkgs/applications/misc/redshift/575.patch
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
diff --git a/pkgs/by-name/ar/arkade/package.nix b/pkgs/by-name/ar/arkade/package.nix
diff --git a/pkgs/by-name/bl/blade-formatter/package.nix b/pkgs/by-name/bl/blade-formatter/package.nix
diff --git a/pkgs/by-name/ca/cargo-xwin/package.nix b/pkgs/by-name/ca/cargo-xwin/package.nix
diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
diff --git a/pkgs/by-name/cl/claude-code/package-lock.json b/pkgs/by-name/cl/claude-code/package-lock.json
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
diff --git a/pkgs/by-name/ga/galculator/package.nix b/pkgs/by-name/ga/galculator/package.nix
diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch b/pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch
diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
diff --git a/pkgs/by-name/la/lasuite-docs/environment_variables.patch b/pkgs/by-name/la/lasuite-docs/environment_variables.patch
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
diff --git a/pkgs/by-name/nc/ncrack/package.nix b/pkgs/by-name/nc/ncrack/package.nix
diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
diff --git a/pkgs/by-name/pb/pbm/package.nix b/pkgs/by-name/pb/pbm/package.nix
diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
diff --git a/pkgs/by-name/re/redmine/Gemfile b/pkgs/by-name/re/redmine/Gemfile
diff --git a/pkgs/by-name/re/redmine/Gemfile.lock b/pkgs/by-name/re/redmine/Gemfile.lock
diff --git a/pkgs/by-name/re/redmine/gemset.nix b/pkgs/by-name/re/redmine/gemset.nix
diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
diff --git a/pkgs/by-name/ty/typescript/package-lock.json b/pkgs/by-name/ty/typescript/package-lock.json
diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
diff --git a/pkgs/by-name/ty/typescript/update.bash b/pkgs/by-name/ty/typescript/update.bash
diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
diff --git a/pkgs/development/coq-modules/parseque/default.nix b/pkgs/development/coq-modules/parseque/default.nix
diff --git a/pkgs/development/coq-modules/stdlib/default.nix b/pkgs/development/coq-modules/stdlib/default.nix
diff --git a/pkgs/development/coq-modules/trakt/default.nix b/pkgs/development/coq-modules/trakt/default.nix
diff --git a/pkgs/development/interpreters/elixir/1.17.nix b/pkgs/development/interpreters/elixir/1.17.nix
diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
diff --git a/pkgs/development/tools/misc/automake/automake-1.15.x.nix b/pkgs/development/tools/misc/automake/automake-1.15.x.nix
diff --git a/pkgs/development/tools/misc/automake/help2man-SOURCE_DATE_EPOCH-support.patch b/pkgs/development/tools/misc/automake/help2man-SOURCE_DATE_EPOCH-support.patch
diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d83444027511ec30b278714ed5779fa886b9d864.patch
