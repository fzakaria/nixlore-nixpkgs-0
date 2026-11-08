From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minitube: fix build with Qt 6.12
Date: Sun, 08 Nov 2026 10:41:21 +0000
Message-ID: <584899.patch.2ebdd5d200e9@nixpkgs.nixlore.dev>
In-Reply-To: <584899@nixpkgs.nixlore.dev>
References: <584899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584899/commits/2ebdd5d200e96dcfc41f249a72317f21424a0c66
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/mi/minitube/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/minitube/package.nix b/pkgs/by-name/mi/minitube/package.nix
index 252bb84e2af8..3fe1f2a4f004 100644
--- a/pkgs/by-name/mi/minitube/package.nix
+++ b/pkgs/by-name/mi/minitube/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace locale/locale.pri \
       --replace-fail '$$[QT_INSTALL_BINS]/lrelease' '${lib.getDev qt6.qttools}/bin/lrelease'
+
+    substituteInPlace lib/media/src/mpv/mpvwidget.cpp \
+      --replace-fail "        Display *display = nullptr;" "        void *display = nullptr;"
   '';
 
   nativeBuildInputs = [
