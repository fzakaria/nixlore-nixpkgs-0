From: "dfdgsdfg" <dfdgsdfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kime: fix Qt5 input context plugin discovery
Date: Fri, 25 Sep 2026 14:02:42 +0000
Message-ID: <566861.patch.1bd74d2efe0a@nixpkgs.nixlore.dev>
In-Reply-To: <566861@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861/commits/1bd74d2efe0a6eb68bb3b24f2d63b468bb484744
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Qt's platform input context interface ID constant instead of the
unversioned upstream literal. Qt5 otherwise ignores the plugin and
Hangul key sequences remain Latin text.

Verified Hangul composition, mode switching, and preedit backspace in
GTK3, GTK4, Qt5, and Qt6 widgets on an isolated Xvfb display.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ki/kime/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index f4dc4b5551b1..92ff98fa6807 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace res/kime.desktop res/kime-xdg-autostart \
       --replace-warn "/usr/bin/kime" "kime"
+
+    # Qt5 also requires the versioned platform input context interface ID.
+    substituteInPlace src/frontends/qt5/src/plugin.hpp \
+      --replace-fail '#define KIME_QT_IID "org.qt-project.Qt.QPlatformInputContextFactoryInterface"' \
+        '#define KIME_QT_IID QPlatformInputContextFactoryInterface_iid'
   '';
 
   dontWrapQtApps = true;
