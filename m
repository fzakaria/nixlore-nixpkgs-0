From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki,anki-bin,anki-utils,anki-sync-server,ankiAddons: mv to pkgs/by-name
Date: Tue, 21 Oct 2025 06:47:06 +0000
Message-ID: <454102.patch.385547cc9aff@nixpkgs.nixlore.dev>
In-Reply-To: <454102@nixpkgs.nixlore.dev>
References: <454102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454102/commits/385547cc9afffacf196fb14fba9a82c9a240cada
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* mv `anki`, `anki-bin`, `anki-sync-server` into pkgs/by-name
  * `ankiAddons` and `anki-utils` are under `anki`
---
 pkgs/by-name/an/anki-bin/package.nix          |  139 +
 pkgs/by-name/an/anki-sync-server/package.nix  |   51 +
 .../addons/adjust-sound-volume/default.nix    |   23 +
 .../an/anki/addons/anki-connect/default.nix   |   27 +
 .../default.nix                               |   27 +
 pkgs/by-name/an/anki/addons/anki-utils.nix    |  127 +
 pkgs/by-name/an/anki/addons/default.nix       |   24 +
 .../addons/local-audio-yomichan/default.nix   |   73 +
 .../an/anki/addons/passfail2/default.nix      |   34 +
 .../addons/puppy-reinforcement/default.nix    |   39 +
 .../an/anki/addons/recolor/default.nix        |   27 +
 ...vite-style-to-anki-review-heatmap.js.patch |   26 +
 .../an/anki/addons/review-heatmap/default.nix |   60 +
 .../addons/reviewer-refocus-card/default.nix  |   30 +
 .../addons/yomichan-forvo-server/default.nix  |   25 +
 pkgs/by-name/an/anki/missing-hashes.json      |   92 +
 pkgs/by-name/an/anki/package.nix              |  322 ++
 .../patches/allow-setting-addons-folder.patch |   15 +
 .../an/anki/patches/disable-auto-update.patch |   15 +
 .../remove-the-gl-library-workaround.patch    |   17 +
 .../patches/skip-formatting-python-code.patch |   31 +
 pkgs/by-name/an/anki/update.sh                |   89 +
 pkgs/by-name/an/anki/uv-deps.json             | 2798 +++++++++++++++++
 pkgs/by-name/an/anki/with-addons.nix          |  107 +
 .../addons/adjust-sound-volume/default.nix    |   23 -
 .../anki/addons/anki-connect/default.nix      |   27 -
 .../default.nix                               |   27 -
 pkgs/games/anki/addons/anki-utils.nix         |  127 -
 pkgs/games/anki/addons/default.nix            |   24 -
 .../addons/local-audio-yomichan/default.nix   |   73 -
 pkgs/games/anki/addons/passfail2/default.nix  |   34 -
 .../addons/puppy-reinforcement/default.nix    |   39 -
 pkgs/games/anki/addons/recolor/default.nix    |   27 -
 ...vite-style-to-anki-review-heatmap.js.patch |   26 -
 .../anki/addons/review-heatmap/default.nix    |   60 -
 .../addons/reviewer-refocus-card/default.nix  |   30 -
 .../addons/yomichan-forvo-server/default.nix  |   25 -
 pkgs/games/anki/bin.nix                       |  139 -
 pkgs/games/anki/default.nix                   |  322 --
 pkgs/games/anki/missing-hashes.json           |   92 -
 .../patches/allow-setting-addons-folder.patch |   15 -
 .../anki/patches/disable-auto-update.patch    |   15 -
 .../remove-the-gl-library-workaround.patch    |   17 -
 .../patches/skip-formatting-python-code.patch |   31 -
 pkgs/games/anki/sync-server.nix               |   51 -
 pkgs/games/anki/update.sh                     |   89 -
 pkgs/games/anki/uv-deps.json                  | 2798 -----------------
 pkgs/games/anki/with-addons.nix               |  107 -
 pkgs/top-level/all-packages.nix               |    9 +-
 49 files changed, 4220 insertions(+), 4225 deletions(-)
 create mode 100644 pkgs/by-name/an/anki-bin/package.nix
 create mode 100644 pkgs/by-name/an/anki-sync-server/package.nix
 create mode 100644 pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/anki-connect/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/anki-utils.nix
 create mode 100644 pkgs/by-name/an/anki/addons/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/passfail2/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/puppy-reinforcement/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/recolor/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch
 create mode 100644 pkgs/by-name/an/anki/addons/review-heatmap/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/yomichan-forvo-server/default.nix
 create mode 100644 pkgs/by-name/an/anki/missing-hashes.json
 create mode 100644 pkgs/by-name/an/anki/package.nix
 create mode 100644 pkgs/by-name/an/anki/patches/allow-setting-addons-folder.patch
 create mode 100644 pkgs/by-name/an/anki/patches/disable-auto-update.patch
 create mode 100644 pkgs/by-name/an/anki/patches/remove-the-gl-library-workaround.patch
 create mode 100644 pkgs/by-name/an/anki/patches/skip-formatting-python-code.patch
 create mode 100755 pkgs/by-name/an/anki/update.sh
 create mode 100644 pkgs/by-name/an/anki/uv-deps.json
 create mode 100644 pkgs/by-name/an/anki/with-addons.nix
 delete mode 100644 pkgs/games/anki/addons/adjust-sound-volume/default.nix
 delete mode 100644 pkgs/games/anki/addons/anki-connect/default.nix
 delete mode 100644 pkgs/games/anki/addons/anki-quizlet-importer-extended/default.nix
 delete mode 100644 pkgs/games/anki/addons/anki-utils.nix
 delete mode 100644 pkgs/games/anki/addons/default.nix
 delete mode 100644 pkgs/games/anki/addons/local-audio-yomichan/default.nix
 delete mode 100644 pkgs/games/anki/addons/passfail2/default.nix
 delete mode 100644 pkgs/games/anki/addons/puppy-reinforcement/default.nix
 delete mode 100644 pkgs/games/anki/addons/recolor/default.nix
 delete mode 100644 pkgs/games/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch
 delete mode 100644 pkgs/games/anki/addons/review-heatmap/default.nix
 delete mode 100644 pkgs/games/anki/addons/reviewer-refocus-card/default.nix
 delete mode 100644 pkgs/games/anki/addons/yomichan-forvo-server/default.nix
 delete mode 100644 pkgs/games/anki/bin.nix
 delete mode 100644 pkgs/games/anki/default.nix
 delete mode 100644 pkgs/games/anki/missing-hashes.json
 delete mode 100644 pkgs/games/anki/patches/allow-setting-addons-folder.patch
 delete mode 100644 pkgs/games/anki/patches/disable-auto-update.patch
 delete mode 100644 pkgs/games/anki/patches/remove-the-gl-library-workaround.patch
 delete mode 100644 pkgs/games/anki/patches/skip-formatting-python-code.patch
 delete mode 100644 pkgs/games/anki/sync-server.nix
 delete mode 100755 pkgs/games/anki/update.sh
 delete mode 100644 pkgs/games/anki/uv-deps.json
 delete mode 100644 pkgs/games/anki/with-addons.nix

[nixlore: this patch is 483703 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
diff --git a/pkgs/by-name/an/anki-sync-server/package.nix b/pkgs/by-name/an/anki-sync-server/package.nix
diff --git a/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix b/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix
diff --git a/pkgs/by-name/an/anki/addons/anki-connect/default.nix b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
diff --git a/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix b/pkgs/by-name/an/anki/addons/anki-quizlet-importer-extended/default.nix
diff --git a/pkgs/by-name/an/anki/addons/anki-utils.nix b/pkgs/by-name/an/anki/addons/anki-utils.nix
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
diff --git a/pkgs/by-name/an/anki/addons/passfail2/default.nix b/pkgs/by-name/an/anki/addons/passfail2/default.nix
diff --git a/pkgs/by-name/an/anki/addons/puppy-reinforcement/default.nix b/pkgs/by-name/an/anki/addons/puppy-reinforcement/default.nix
diff --git a/pkgs/by-name/an/anki/addons/recolor/default.nix b/pkgs/by-name/an/anki/addons/recolor/default.nix
diff --git a/pkgs/by-name/an/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch b/pkgs/by-name/an/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch
diff --git a/pkgs/by-name/an/anki/addons/review-heatmap/default.nix b/pkgs/by-name/an/anki/addons/review-heatmap/default.nix
diff --git a/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix b/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
diff --git a/pkgs/by-name/an/anki/addons/yomichan-forvo-server/default.nix b/pkgs/by-name/an/anki/addons/yomichan-forvo-server/default.nix
diff --git a/pkgs/by-name/an/anki/missing-hashes.json b/pkgs/by-name/an/anki/missing-hashes.json
diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
diff --git a/pkgs/by-name/an/anki/patches/allow-setting-addons-folder.patch b/pkgs/by-name/an/anki/patches/allow-setting-addons-folder.patch
diff --git a/pkgs/by-name/an/anki/patches/disable-auto-update.patch b/pkgs/by-name/an/anki/patches/disable-auto-update.patch
diff --git a/pkgs/by-name/an/anki/patches/remove-the-gl-library-workaround.patch b/pkgs/by-name/an/anki/patches/remove-the-gl-library-workaround.patch
diff --git a/pkgs/by-name/an/anki/patches/skip-formatting-python-code.patch b/pkgs/by-name/an/anki/patches/skip-formatting-python-code.patch
diff --git a/pkgs/by-name/an/anki/update.sh b/pkgs/by-name/an/anki/update.sh
diff --git a/pkgs/by-name/an/anki/uv-deps.json b/pkgs/by-name/an/anki/uv-deps.json
diff --git a/pkgs/by-name/an/anki/with-addons.nix b/pkgs/by-name/an/anki/with-addons.nix
diff --git a/pkgs/games/anki/addons/adjust-sound-volume/default.nix b/pkgs/games/anki/addons/adjust-sound-volume/default.nix
diff --git a/pkgs/games/anki/addons/anki-connect/default.nix b/pkgs/games/anki/addons/anki-connect/default.nix
diff --git a/pkgs/games/anki/addons/anki-quizlet-importer-extended/default.nix b/pkgs/games/anki/addons/anki-quizlet-importer-extended/default.nix
diff --git a/pkgs/games/anki/addons/anki-utils.nix b/pkgs/games/anki/addons/anki-utils.nix
diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
diff --git a/pkgs/games/anki/addons/local-audio-yomichan/default.nix b/pkgs/games/anki/addons/local-audio-yomichan/default.nix
diff --git a/pkgs/games/anki/addons/passfail2/default.nix b/pkgs/games/anki/addons/passfail2/default.nix
diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
diff --git a/pkgs/games/anki/addons/recolor/default.nix b/pkgs/games/anki/addons/recolor/default.nix
diff --git a/pkgs/games/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch b/pkgs/games/anki/addons/review-heatmap/0001-Apply-vite-style-to-anki-review-heatmap.js.patch
diff --git a/pkgs/games/anki/addons/review-heatmap/default.nix b/pkgs/games/anki/addons/review-heatmap/default.nix
diff --git a/pkgs/games/anki/addons/reviewer-refocus-card/default.nix b/pkgs/games/anki/addons/reviewer-refocus-card/default.nix
diff --git a/pkgs/games/anki/addons/yomichan-forvo-server/default.nix b/pkgs/games/anki/addons/yomichan-forvo-server/default.nix
diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
diff --git a/pkgs/games/anki/missing-hashes.json b/pkgs/games/anki/missing-hashes.json
diff --git a/pkgs/games/anki/patches/allow-setting-addons-folder.patch b/pkgs/games/anki/patches/allow-setting-addons-folder.patch
diff --git a/pkgs/games/anki/patches/disable-auto-update.patch b/pkgs/games/anki/patches/disable-auto-update.patch
diff --git a/pkgs/games/anki/patches/remove-the-gl-library-workaround.patch b/pkgs/games/anki/patches/remove-the-gl-library-workaround.patch
diff --git a/pkgs/games/anki/patches/skip-formatting-python-code.patch b/pkgs/games/anki/patches/skip-formatting-python-code.patch
diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
diff --git a/pkgs/games/anki/uv-deps.json b/pkgs/games/anki/uv-deps.json
diff --git a/pkgs/games/anki/with-addons.nix b/pkgs/games/anki/with-addons.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/385547cc9afffacf196fb14fba9a82c9a240cada.patch
