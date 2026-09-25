From: "dfdgsdfg" <dfdgsdfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kime: use upstream Qt5 input context fix
Date: Fri, 25 Sep 2026 14:02:43 +0000
Message-ID: <566861.patch.70bdc5fc35c1@nixpkgs.nixlore.dev>
In-Reply-To: <566861@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861/commits/70bdc5fc35c1fa08fff5183d5c28fe16997d7e3a
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the downstream header substitution with the unmodified code fix
from Riey/kime#785 (bf443176f2eb49899daf819618c0be322cba3d55), fetched
with a pinned hash. Upstream passes the versioned IID to both moc and
the C++ compiler in the Qt5 Meson recipe.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ki/kime/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index 92ff98fa6807..4ed345bd6e34 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -5,6 +5,7 @@
   rustc,
   cargo,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   meson,
   ninja,
@@ -49,15 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FP7uHsLVozB6kpwCuNFrYY2j6RQUL6n41hfvlFN5/qI=";
   };
 
+  patches = [
+    # Qt5 input context discovery fix from upstream #785, merged after the 3.2.0 release.
+    (fetchpatch {
+      url = "https://github.com/Riey/kime/commit/bf443176f2eb49899daf819618c0be322cba3d55.patch";
+      hash = "sha256-PTomeZnWegDtbyZGVxGHtdK+jp9fB7zp1Du9EdOsHuM=";
+    })
+  ];
+
   # Replace autostart path
   postPatch = ''
     substituteInPlace res/kime.desktop res/kime-xdg-autostart \
       --replace-warn "/usr/bin/kime" "kime"
 
-    # Qt5 also requires the versioned platform input context interface ID.
-    substituteInPlace src/frontends/qt5/src/plugin.hpp \
-      --replace-fail '#define KIME_QT_IID "org.qt-project.Qt.QPlatformInputContextFactoryInterface"' \
-        '#define KIME_QT_IID QPlatformInputContextFactoryInterface_iid'
   '';
 
   dontWrapQtApps = true;
