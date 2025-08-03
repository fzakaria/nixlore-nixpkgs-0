From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] [mobile] QPair with const member types is problematic
Date: Sun, 03 Aug 2025 13:21:33 +0000
Message-ID: <430636.patch.03cda7d91b7c@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/03cda7d91b7c35fa749a79102f040e769904d47d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on compiler version and Qt version, this may or may not
compile; typical errors look like this:

/usr/include/qt5/QtCore/qlist.h:471:35: error: use of deleted function 'QPair<const QStringList, const QString>& QPair<const QStringList, const QString>::operator=(const QPair<const QStringList, const QString>&)'
  471 |     else *reinterpret_cast<T*>(n) = t;
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/usr/include/qt5/QtCore/qpair.h:49:8: note: 'QPair<const QStringList, const QString>& QPair<const QStringList, const QString>::operator=(const QPair<const QStringList, const QString>&)' is implicitly deleted because the default definition would be ill-formed:
   49 | struct QPair
      |        ^~~~~
---
 .../src/modules/mobile/PartitionJob.cpp                         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index 618e5eda911b..47eb33d76972 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -75,7 +75,7 @@ PartitionJob::exec()
     QString passwordStdin = m_password + "\n";
     QString dev = m_targetDeviceRoot;
 
-    QList< QPair<const QStringList, const QString> > commands = {
+    QList< QPair<QStringList, QString> > commands = {
         {{"mkdir", "-p", pathMount}, QString()},
     };
 
