From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitsas: fix build
Date: Mon, 17 Nov 2025 06:15:35 +0000
Message-ID: <462485.patch.8bf2a037566e@nixpkgs.nixlore.dev>
In-Reply-To: <462485@nixpkgs.nixlore.dev>
References: <462485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462485/commits/8bf2a037566e7b25cd50b08b69bd9a4ba38f4274
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ki/kitsas/fix-qt610-euro-arg.patch        | 23 +++++++++++++++++++
 pkgs/by-name/ki/kitsas/package.nix            |  5 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch

diff --git a/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch b/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch
new file mode 100644
index 000000000000..e271649ae8f2
--- /dev/null
+++ b/pkgs/by-name/ki/kitsas/fix-qt610-euro-arg.patch
@@ -0,0 +1,23 @@
+diff --git a/kitsas/kirjaus/kirjauswg.cpp b/kitsas/kirjaus/kirjauswg.cpp
+--- a/kitsas/kirjaus/kirjauswg.cpp
++++ b/kitsas/kirjaus/kirjauswg.cpp
+@@ -499,7 +499,7 @@ void KirjausWg::paivita(bool muokattu, int virheet, const Euro &debet, const Eu
+     } else if( virheet & Tosite::EITASMAAPVM) {
+         ui->varoTeksti->setText( tr("Debet ja kredit eivät täsmää jokaisella päivämäärällä."));
+     }  else if( debet ) {
+-        ui->varoTeksti->setText( tr("Summa %L1 €").arg(debet,0,'f',2) );
++        ui->varoTeksti->setText( tr("Summa %L1 €").arg(debet.toDouble(),0,'f',2) );
+     }
+
+
+diff --git a/kitsas/selaus/tositeselausmodel.cpp b/kitsas/selaus/tositeselausmodel.cpp
+--- a/kitsas/selaus/tositeselausmodel.cpp
++++ b/kitsas/selaus/tositeselausmodel.cpp
+@@ -18,6 +18,7 @@
+ #include <QSqlQuery>
+
+ #include <QDebug>
++#include <QJsonValue>
+ #include <QSqlError>
+
+ #include "db/yhteysmodel.h"
diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index f39b61eb7638..0b3c345e17d7 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-4FCfpUFfi+N207SEAKz8nLpVS8MxfmDwM6r6i5pyqEM=";
   };
 
+  patches = [
+    # Fix Qt 6.10 compatibility: QString::arg() no longer accepts Euro type directly
+    ./fix-qt610-euro-arg.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     qt6.qmake
