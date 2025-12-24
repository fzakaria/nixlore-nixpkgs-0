From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kitsas: 5.9 -> 5.11.1
Date: Wed, 24 Dec 2025 12:08:23 +0000
Message-ID: <473836.patch.24d56afa7b28@nixpkgs.nixlore.dev>
In-Reply-To: <473836@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836/commits/24d56afa7b281db85f94dba3451040cb377a6ae5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ki/kitsas/fix-qt610-euro-arg.patch        | 23 -------------------
 pkgs/by-name/ki/kitsas/package.nix            |  9 ++------
 2 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch

diff --git a/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch b/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch
deleted file mode 100644
index e271649ae8f2..000000000000
--- a/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/kitsas/kirjaus/kirjauswg.cpp b/kitsas/kirjaus/kirjauswg.cpp
---- a/kitsas/kirjaus/kirjauswg.cpp
-+++ b/kitsas/kirjaus/kirjauswg.cpp
-@@ -499,7 +499,7 @@ void KirjausWg::paivita(bool muokattu, int virheet, const Euro &debet, const Eu
-     } else if( virheet & Tosite::EITASMAAPVM) {
-         ui->varoTeksti->setText( tr("Debet ja kredit eivät täsmää jokaisella päivämäärällä."));
-     }  else if( debet ) {
--        ui->varoTeksti->setText( tr("Summa %L1 €").arg(debet,0,'f',2) );
-+        ui->varoTeksti->setText( tr("Summa %L1 €").arg(debet.toDouble(),0,'f',2) );
-     }
-
-
-diff --git a/kitsas/selaus/tositeselausmodel.cpp b/kitsas/selaus/tositeselausmodel.cpp
---- a/kitsas/selaus/tositeselausmodel.cpp
-+++ b/kitsas/selaus/tositeselausmodel.cpp
-@@ -18,6 +18,7 @@
- #include <QSqlQuery>
-
- #include <QDebug>
-+#include <QJsonValue>
- #include <QSqlError>
-
- #include "db/yhteysmodel.h"
diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index 5dbe1106eee9..caae2094cce0 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -10,20 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kitsas";
-  version = "5.9";
+  version = "5.11.1";
 
   src = fetchFromGitHub {
     owner = "artoh";
     repo = "kitupiikki";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4FCfpUFfi+N207SEAKz8nLpVS8MxfmDwM6r6i5pyqEM=";
+    hash = "sha256-ZU6b7Yl/dE0vk8UfyEVXtpt4ANnuKInvJ/RZYbIZj+Y=";
   };
 
-  patches = [
-    # Fix Qt 6.10 compatibility: QString::arg() no longer accepts Euro type directly
-    ./fix-qt610-euro-arg.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
     qt6.qmake
