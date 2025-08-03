From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] [unpackfsc] Load and log configuration
Date: Sun, 03 Aug 2025 13:22:28 +0000
Message-ID: <430636.patch.8ea06c3c9a9e@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/8ea06c3c9a9efbc4b93fa153c81fb1210fb1e67a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/unpackfsc/Config.cpp          | 46 ++++++++++++++++++-
 .../src/modules/unpackfsc/Config.h            |  6 ++-
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    |  8 ++++
 3 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
index a324cb596c7b..7c486d273f7a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
@@ -9,7 +9,9 @@
 
 #include "Config.h"
 
-#include "utils/NamedEnum.h"
+#include <utils/Logger.h>
+#include <utils/NamedEnum.h>
+#include <utils/Variant.h>
 
 Config::Config( QObject* parent )
     : Calamares::ModuleSystem::Config( parent )
@@ -18,7 +20,49 @@ Config::Config( QObject* parent )
 
 Config::~Config() {}
 
+static const NamedEnumTable< UnpackEntry::Type > typeNames()
+{
+    using T = UnpackEntry::Type;
+
+    static const NamedEnumTable< T > names {
+        { "none", T::None },
+        { "fsarchiver", T::FSArchive },
+        { "fsarchive", T::FSArchive },
+        { "fsa", T::FSArchive }
+    };
+
+    return names;
+}
+
 void
 Config::setConfigurationMap( const QVariantMap& map )
 {
+    Logger::Once o;
+
+    const auto items = map["unpack"].toList();
+    for( const auto& i : items )
+    {
+        QVariantMap entryData = i.toMap();
+        QString source = CalamaresUtils::getString(entryData, "source" );
+        QString sourceTypeName = CalamaresUtils::getString(entryData, "sourcefs" );
+        if ( source.isEmpty() || sourceTypeName.isEmpty() )
+        {
+            cDebug() << o << "Skipping item with bad source data:" << entryData;
+            continue;
+        }
+        bool bogus = false;
+        UnpackEntry::Type sourceType = typeNames().find( sourceTypeName, bogus );
+        if ( sourceType == UnpackEntry::Type::None )
+        {
+            cDebug() << o << "Skipping item with source type None";
+            continue;
+        }
+        QString destination = CalamaresUtils::getString(entryData, "destination" );
+        if ( destination.isEmpty() )
+        {
+            cDebug() << o << "Skipping item with empty destination";
+            continue;
+        }
+        m_entries.append( { source, destination, sourceType } );
+    }
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
index a17a7f820dbd..08cd0810c155 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
@@ -27,6 +27,8 @@ struct UnpackEntry
     Type type;
 };
 
+using UnpackEntryList = QList< UnpackEntry >;
+
 class Config : public Calamares::ModuleSystem::Config
 {
     Q_OBJECT
@@ -36,8 +38,10 @@ public:
 
     void setConfigurationMap( const QVariantMap& map ) override;
 
+    const UnpackEntryList entries() const { return m_entries; }
+
 private:
-    QList< UnpackEntry > m_entries;
+    UnpackEntryList m_entries;
 };
 
 #endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
index a337c31cb192..70b9435733f9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -9,6 +9,8 @@
 
 #include "UnpackFSCJob.h"
 
+#include <utils/Logger.h>
+
 UnpackFSCJob::UnpackFSCJob( QObject* parent )
     : Calamares::CppJob( parent )
 {
@@ -25,6 +27,12 @@ UnpackFSCJob::prettyName() const
 Calamares::JobResult
 UnpackFSCJob::exec()
 {
+    cDebug() << "Unpacking" << m_config.entries().count() << "entries";
+    for ( const auto& i : m_config.entries() )
+    {
+        cDebug() << Logger::SubEntry << i.source << "->" << i.destination;
+    }
+
     return Calamares::JobResult::ok();
 }
 
