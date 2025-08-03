From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] [unpackfsc] Support functions for Runners
Date: Sun, 03 Aug 2025 13:22:51 +0000
Message-ID: <430636.patch.de1f7497a5ab@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/de1f7497a5abcb0ae7c8a5f17ae30456850adca3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/unpackfsc/Runners.cpp                 | 11 ++++++++++-
 .../src/modules/unpackfsc/Runners.h                   |  8 ++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
index d35b7d2f899a..166cb2958e2b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
@@ -10,6 +10,7 @@
 #include "Runners.h"
 
 #include <QFileInfo>
+#include <QStandardPaths>
 
 Runner::Runner( const QString& source, const QString& destination )
     : m_source( source )
@@ -22,5 +23,13 @@ Runner::~Runner() {}
 bool
 Runner::checkSourceExists() const
 {
-    return false;
+    QFileInfo fi( m_source );
+    return fi.exists() && fi.isReadable();
+}
+
+bool
+Runner::checkToolExists( const QString& toolName, QString& fullPath )
+{
+    fullPath = QStandardPaths::findExecutable( toolName );
+    return !fullPath.isEmpty();
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
index bacfe88901d5..b0a8add77741 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
@@ -30,6 +30,14 @@ public:
      */
     bool checkSourceExists() const;
 
+    /** @brief Check that a named tool (executable) exists in the search path.
+     *
+     * Returns @c true if the tool is found and sets @p fullPath
+     * to the full path of that tool; returns @c false and clears
+     * @p fullPath otherwise.
+     */
+    static bool checkToolExists( const QString& toolName, QString& fullPath );
+
 Q_SIGNALS:
     // Progress?
 
