From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] [unpackfsc] Simplify to **one** unpack action
Date: Sun, 03 Aug 2025 13:22:43 +0000
Message-ID: <430636.patch.dd5f5e282429@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/dd5f5e282429189db01633f2280ca7e6899f40e4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole getup with multiple unpack actions makes the module
more complicated; instead, use one unpack action only. If there
are more of them, use multiple instances.

Similarly, remove the Config object: The **view** modules need a
Config object, because the config can be used by multiple UIs, and
we don't want to mix UI with business logic. For a single job,
that's different. Just put the job config in the job itself.
---
 .../src/modules/unpackfsc/CMakeLists.txt      |  1 -
 .../src/modules/unpackfsc/Config.cpp          | 68 -------------------
 .../src/modules/unpackfsc/Config.h            | 47 -------------
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    | 52 +++++++++++---
 .../src/modules/unpackfsc/UnpackFSCJob.h      | 13 +++-
 .../src/modules/unpackfsc/unpackfsc.conf      | 32 +++------
 6 files changed, 65 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
index a77f4a72921e..c46dfeddbc54 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
@@ -5,7 +5,6 @@ calamares_add_plugin( unpackfsc
     TYPE job
     EXPORT_MACRO PLUGINDLLEXPORT_PRO
     SOURCES
-        Config.cpp
         UnpackFSCJob.cpp
     SHARED_LIB
 )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
deleted file mode 100644
index 7c486d273f7a..000000000000
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
+++ /dev/null
@@ -1,68 +0,0 @@
-/* === This file is part of Calamares - <https://calamares.io> ===
- *
- *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
- *   SPDX-License-Identifier: GPL-3.0-or-later
- *
- *   Calamares is Free Software: see the License-Identifier above.
- *
- */
-
-#include "Config.h"
-
-#include <utils/Logger.h>
-#include <utils/NamedEnum.h>
-#include <utils/Variant.h>
-
-Config::Config( QObject* parent )
-    : Calamares::ModuleSystem::Config( parent )
-{
-}
-
-Config::~Config() {}
-
-static const NamedEnumTable< UnpackEntry::Type > typeNames()
-{
-    using T = UnpackEntry::Type;
-
-    static const NamedEnumTable< T > names {
-        { "none", T::None },
-        { "fsarchiver", T::FSArchive },
-        { "fsarchive", T::FSArchive },
-        { "fsa", T::FSArchive }
-    };
-
-    return names;
-}
-
-void
-Config::setConfigurationMap( const QVariantMap& map )
-{
-    Logger::Once o;
-
-    const auto items = map["unpack"].toList();
-    for( const auto& i : items )
-    {
-        QVariantMap entryData = i.toMap();
-        QString source = CalamaresUtils::getString(entryData, "source" );
-        QString sourceTypeName = CalamaresUtils::getString(entryData, "sourcefs" );
-        if ( source.isEmpty() || sourceTypeName.isEmpty() )
-        {
-            cDebug() << o << "Skipping item with bad source data:" << entryData;
-            continue;
-        }
-        bool bogus = false;
-        UnpackEntry::Type sourceType = typeNames().find( sourceTypeName, bogus );
-        if ( sourceType == UnpackEntry::Type::None )
-        {
-            cDebug() << o << "Skipping item with source type None";
-            continue;
-        }
-        QString destination = CalamaresUtils::getString(entryData, "destination" );
-        if ( destination.isEmpty() )
-        {
-            cDebug() << o << "Skipping item with empty destination";
-            continue;
-        }
-        m_entries.append( { source, destination, sourceType } );
-    }
-}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
deleted file mode 100644
index 08cd0810c155..000000000000
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
+++ /dev/null
@@ -1,47 +0,0 @@
-/* === This file is part of Calamares - <https://calamares.io> ===
- *
- *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
- *   SPDX-License-Identifier: GPL-3.0-or-later
- *
- *   Calamares is Free Software: see the License-Identifier above.
- *
- */
-
-#ifndef UNPACKFSC_CONFIG_H
-#define UNPACKFSC_CONFIG_H
-
-#include <modulesystem/Config.h>
-
-#include <QList>
-
-struct UnpackEntry
-{
-    enum class Type
-    {
-        None,  /// << Invalid
-        FSArchive
-    };
-
-    QString source;
-    QString destination;
-    Type type;
-};
-
-using UnpackEntryList = QList< UnpackEntry >;
-
-class Config : public Calamares::ModuleSystem::Config
-{
-    Q_OBJECT
-public:
-    Config( QObject* parent = nullptr );
-    ~Config() override;
-
-    void setConfigurationMap( const QVariantMap& map ) override;
-
-    const UnpackEntryList entries() const { return m_entries; }
-
-private:
-    UnpackEntryList m_entries;
-};
-
-#endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
index 70b9435733f9..0c38bb5c19aa 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -10,6 +10,25 @@
 #include "UnpackFSCJob.h"
 
 #include <utils/Logger.h>
+#include <utils/NamedEnum.h>
+#include <utils/Variant.h>
+
+static const NamedEnumTable< UnpackFSCJob::Type > typeNames()
+{
+    using T = UnpackFSCJob::Type;
+
+    static const NamedEnumTable< T > names {
+        { "none", T::None },
+        { "fsarchiver", T::FSArchive },
+        { "fsarchive", T::FSArchive },
+        { "fsa", T::FSArchive },
+        { "squashfs", T::Squashfs },
+        { "squash", T::Squashfs },
+        { "unsquash", T::Squashfs },
+    };
+
+    return names;
+}
 
 UnpackFSCJob::UnpackFSCJob( QObject* parent )
     : Calamares::CppJob( parent )
@@ -27,19 +46,36 @@ UnpackFSCJob::prettyName() const
 Calamares::JobResult
 UnpackFSCJob::exec()
 {
-    cDebug() << "Unpacking" << m_config.entries().count() << "entries";
-    for ( const auto& i : m_config.entries() )
-    {
-        cDebug() << Logger::SubEntry << i.source << "->" << i.destination;
-    }
-
     return Calamares::JobResult::ok();
 }
 
 void
-UnpackFSCJob::setConfigurationMap( const QVariantMap& configurationMap )
+UnpackFSCJob::setConfigurationMap( const QVariantMap& map )
 {
-    m_config.setConfigurationMap( configurationMap );
+    QString source = CalamaresUtils::getString(map, "source" );
+    QString sourceTypeName = CalamaresUtils::getString(map, "sourcefs" );
+    if ( source.isEmpty() || sourceTypeName.isEmpty() )
+    {
+        cWarning() << "Skipping item with bad source data:" << map;
+        return;
+    }
+    bool bogus = false;
+    Type sourceType = typeNames().find( sourceTypeName, bogus );
+    if ( sourceType == Type::None )
+    {
+        cWarning() << "Skipping item with source type None";
+        return;
+    }
+    QString destination = CalamaresUtils::getString(map, "destination" );
+    if ( destination.isEmpty() )
+    {
+        cWarning() << "Skipping item with empty destination";
+        return;
+    }
+
+    m_source = source;
+    m_destination = destination;
+    m_type = sourceType;
 }
 
 CALAMARES_PLUGIN_FACTORY_DEFINITION( UnpackFSCFactory, registerPlugin< UnpackFSCJob >(); )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
index d7aa57a2b356..7c404cfb60d7 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
@@ -10,8 +10,6 @@
 #ifndef UNPACKFSC_UNPACKFSCJOB_H
 #define UNPACKFSC_UNPACKFSCJOB_H
 
-#include "Config.h"
-
 #include <CppJob.h>
 #include <DllMacro.h>
 #include <utils/PluginFactory.h>
@@ -21,6 +19,13 @@ class PLUGINDLLEXPORT UnpackFSCJob : public Calamares::CppJob
     Q_OBJECT
 
 public:
+    enum class Type
+    {
+        None,  /// << Invalid
+        FSArchive,
+        Squashfs,
+    };
+
     explicit UnpackFSCJob( QObject* parent = nullptr );
     ~UnpackFSCJob() override;
 
@@ -31,7 +36,9 @@ public:
     void setConfigurationMap( const QVariantMap& configurationMap ) override;
 
 private:
-    Config m_config;
+    QString m_source;
+    QString m_destination;
+    Type m_type = Type::None;
 };
 
 CALAMARES_PLUGIN_FACTORY_DECLARATION( UnpackFSCFactory )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
index 536ff9ef0256..3e7998200f6e 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
@@ -1,41 +1,31 @@
 # SPDX-FileCopyrightText: no
 # SPDX-License-Identifier: CC0-1.0
 #
-# Unpack a filesystem. Multiple sources are supported, and
-# they may be "packed" in different ways. Supported ways to
-# "pack" the filesystem are:
+# Unpack a filesystem. Supported ways to "pack" the filesystem are:
 #   - fsarchiver
-# (currently just the one)
+#   - squashfs
 #
 # Configuration:
 #
 #   from globalstorage: rootMountPoint
-#   from job configuration: the items to unpack
+#   from job configuration: the item to unpack
 #
-# *Typical* use will have just a single entry.
 
 ---
-# Each list item is unpacked, in order, to the target system.
+# This module is configured a lot like the items in the *unpackfs*
+# module, but with only **one** item. Use multiple instances for
+# unpacking more than one filesystem.
 #
-# Each list item has the following **mandatory** attributes:
+# There are the following **mandatory** keys:
 #   - *source* path relative to the live / intstalling system to the image
 #   - *sourcefs* the type of the source files; valid entries are
 #       - `none` (this entry is ignored; kind of useless)
 #       - `fsarchiver`
+#       - `squashfs`
 #   - *destination* path relative to rootMountPoint (so in the target
 #       system) where this filesystem is unpacked. It may be an
 #       empty string, which effectively is / (the root) of the target
 #       system.
-#
-# Each list item **optionally** can include the following attributes:
-#   - *weight* is useful when the entries take wildly different
-#       times to unpack (e.g. with a root FS, and one single file)
-#       and the total weight of this module should be distributed
-#       differently between the entries. (This is only relevant when
-#       there is more than one entry; by default all the entries
-#       have the same weight, 1)
-unpack:
-    -   source: /data/rootfs.fsa
-        sourcefs: fsarchiver
-        destination: "/"
-        weight: 1
+source: /data/rootfs.fsa
+sourcefs: fsarchiver
+destination: "/"
