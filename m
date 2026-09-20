From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: 0-unstable-2025-12-10 -> 0-unstable-2026-09-09
Date: Sun, 20 Sep 2026 23:54:30 +0000
Message-ID: <565376.patch.4ce1d8f1f706@nixpkgs.nixlore.dev>
In-Reply-To: <565376@nixpkgs.nixlore.dev>
References: <565376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565376/commits/4ce1d8f1f706ed17d4a28f340404c80a74d89f06
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/local-audio-yomichan/default.nix   | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index d2d0de074fad..619ce8cc07a8 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -7,21 +7,22 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "local-audio-yomichan";
-  version = "0-unstable-2025-12-10";
+  version = "0-unstable-2026-09-09";
   src = fetchFromGitHub {
     owner = "yomidevs";
     repo = "local-audio-yomichan";
-    rev = "2cbabbc75b4195b75033adf059d2a5ff037f60a6";
+    rev = "649fb927751a76078348cf90b22e5382cb8bc24e";
     sparseCheckout = [ "plugin" ];
-    hash = "sha256-bsvxossIkZb8SuaNUzQX/xll3yb173TigXnrg5GA390=";
+    hash = "sha256-sTOVQTAycy+6r69EnA5JhiXEK45tXKdzCUS6tlSekvk=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   processUserFiles = ''
     # Addon will try to load extra stuff unless Python package name is "plugin".
     temp=$(mktemp -d)
     ln -s $PWD $temp/plugin
-    # Addoon expects `user_files` dir at `$XDG_DATA_HOME/local-audio-yomichan`
-    ln -s $PWD/user_files $temp/local-audio-yomichan
+
+    mkdir $temp/local-audio-yomichan
+    ln -s $PWD/user_files $temp/local-audio-yomichan/user_files
 
     PYTHONPATH=$temp \
     WO_ANKI=1 \
