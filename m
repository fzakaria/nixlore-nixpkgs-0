From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: fix darwin db init
Date: Thu, 10 Dec 2026 16:24:36 +0000
Message-ID: <600400.patch.f8a12f198455@nixpkgs.nixlore.dev>
In-Reply-To: <600400@nixpkgs.nixlore.dev>
References: <600400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600400/commits/f8a12f198455c5ad49a3187eccd8400d19ce7353
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin will use `$HOME/Library/Application Support/local-audio-yomichan` on darwin as db path, also symlink userfiles there.
---
 pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index d2d0de074fad..6f12b794fbf2 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -23,9 +23,14 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     # Addoon expects `user_files` dir at `$XDG_DATA_HOME/local-audio-yomichan`
     ln -s $PWD/user_files $temp/local-audio-yomichan
 
+    # And at `$HOME/Library/Application Support/local-audio-yomichan` on darwin
+    mkdir -p "$temp/Library/Application Support"
+    ln -s $PWD/user_files "$temp/Library/Application Support/local-audio-yomichan"
+
     PYTHONPATH=$temp \
     WO_ANKI=1 \
     XDG_DATA_HOME=$temp \
+    HOME=$temp \
     ${lib.getExe python3} -c \
       "from plugin import db_utils; \
        db_utils.init_db()"
