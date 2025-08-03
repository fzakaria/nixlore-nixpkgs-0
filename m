From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] [unpackfsc] Stub of unpackfsc
Date: Sun, 03 Aug 2025 13:22:27 +0000
Message-ID: <430636.patch.de708e512440@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/de708e5124401108437438fe536ed515bf6b2517
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is supposed to use fsarchiver (or similar tools)
to unpack a filesystem to the target. In many ways it is like
the rawfs module.
---
 .../src/CMakeLists.txt                        |  1 +
 .../src/modules/unpackfsc/CMakeLists.txt      | 11 +++++
 .../src/modules/unpackfsc/Config.cpp          | 24 +++++++++++
 .../src/modules/unpackfsc/Config.h            | 43 +++++++++++++++++++
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    | 37 ++++++++++++++++
 .../src/modules/unpackfsc/UnpackFSCJob.h      | 39 +++++++++++++++++
 .../src/modules/unpackfsc/unpackfsc.conf      | 41 ++++++++++++++++++
 .../modules/unpackfsc/unpackfsc.schema.yaml   | 19 ++++++++
 8 files changed, 215 insertions(+)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.schema.yaml

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index 2c2e7f49e8fe..33742cb9fadc 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -103,6 +103,7 @@ calamares_add_module_subdirectory( modules/mobile LIST_SKIPPED_MODULES )
 calamares_add_module_subdirectory( modules/os-freebsd LIST_SKIPPED_MODULES )
 calamares_add_module_subdirectory( modules/os-nixos LIST_SKIPPED_MODULES )
 calamares_add_module_subdirectory( modules/slowpython LIST_SKIPPED_MODULES )  # Python job
+calamares_add_module_subdirectory( modules/unpackfsc LIST_SKIPPED_MODULES )
 
 # If modules cannot be built, they usually call a macro
 # which builds a list of explanations; show that list.
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
new file mode 100644
index 000000000000..a77f4a72921e
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
@@ -0,0 +1,11 @@
+# SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+# SPDX-License-Identifier: GPL-3.0-or-later
+
+calamares_add_plugin( unpackfsc
+    TYPE job
+    EXPORT_MACRO PLUGINDLLEXPORT_PRO
+    SOURCES
+        Config.cpp
+        UnpackFSCJob.cpp
+    SHARED_LIB
+)
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
new file mode 100644
index 000000000000..a324cb596c7b
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.cpp
@@ -0,0 +1,24 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#include "Config.h"
+
+#include "utils/NamedEnum.h"
+
+Config::Config( QObject* parent )
+    : Calamares::ModuleSystem::Config( parent )
+{
+}
+
+Config::~Config() {}
+
+void
+Config::setConfigurationMap( const QVariantMap& map )
+{
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
new file mode 100644
index 000000000000..a17a7f820dbd
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Config.h
@@ -0,0 +1,43 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#ifndef UNPACKFSC_CONFIG_H
+#define UNPACKFSC_CONFIG_H
+
+#include <modulesystem/Config.h>
+
+#include <QList>
+
+struct UnpackEntry
+{
+    enum class Type
+    {
+        None,  /// << Invalid
+        FSArchive
+    };
+
+    QString source;
+    QString destination;
+    Type type;
+};
+
+class Config : public Calamares::ModuleSystem::Config
+{
+    Q_OBJECT
+public:
+    Config( QObject* parent = nullptr );
+    ~Config() override;
+
+    void setConfigurationMap( const QVariantMap& map ) override;
+
+private:
+    QList< UnpackEntry > m_entries;
+};
+
+#endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
new file mode 100644
index 000000000000..a337c31cb192
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -0,0 +1,37 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#include "UnpackFSCJob.h"
+
+UnpackFSCJob::UnpackFSCJob( QObject* parent )
+    : Calamares::CppJob( parent )
+{
+}
+
+UnpackFSCJob::~UnpackFSCJob() {}
+
+QString
+UnpackFSCJob::prettyName() const
+{
+    return tr( "Unpack filesystems" );
+}
+
+Calamares::JobResult
+UnpackFSCJob::exec()
+{
+    return Calamares::JobResult::ok();
+}
+
+void
+UnpackFSCJob::setConfigurationMap( const QVariantMap& configurationMap )
+{
+    m_config.setConfigurationMap( configurationMap );
+}
+
+CALAMARES_PLUGIN_FACTORY_DEFINITION( UnpackFSCFactory, registerPlugin< UnpackFSCJob >(); )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
new file mode 100644
index 000000000000..d7aa57a2b356
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.h
@@ -0,0 +1,39 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#ifndef UNPACKFSC_UNPACKFSCJOB_H
+#define UNPACKFSC_UNPACKFSCJOB_H
+
+#include "Config.h"
+
+#include <CppJob.h>
+#include <DllMacro.h>
+#include <utils/PluginFactory.h>
+
+class PLUGINDLLEXPORT UnpackFSCJob : public Calamares::CppJob
+{
+    Q_OBJECT
+
+public:
+    explicit UnpackFSCJob( QObject* parent = nullptr );
+    ~UnpackFSCJob() override;
+
+    QString prettyName() const override;
+
+    Calamares::JobResult exec() override;
+
+    void setConfigurationMap( const QVariantMap& configurationMap ) override;
+
+private:
+    Config m_config;
+};
+
+CALAMARES_PLUGIN_FACTORY_DECLARATION( UnpackFSCFactory )
+
+#endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
new file mode 100644
index 000000000000..536ff9ef0256
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.conf
@@ -0,0 +1,41 @@
+# SPDX-FileCopyrightText: no
+# SPDX-License-Identifier: CC0-1.0
+#
+# Unpack a filesystem. Multiple sources are supported, and
+# they may be "packed" in different ways. Supported ways to
+# "pack" the filesystem are:
+#   - fsarchiver
+# (currently just the one)
+#
+# Configuration:
+#
+#   from globalstorage: rootMountPoint
+#   from job configuration: the items to unpack
+#
+# *Typical* use will have just a single entry.
+
+---
+# Each list item is unpacked, in order, to the target system.
+#
+# Each list item has the following **mandatory** attributes:
+#   - *source* path relative to the live / intstalling system to the image
+#   - *sourcefs* the type of the source files; valid entries are
+#       - `none` (this entry is ignored; kind of useless)
+#       - `fsarchiver`
+#   - *destination* path relative to rootMountPoint (so in the target
+#       system) where this filesystem is unpacked. It may be an
+#       empty string, which effectively is / (the root) of the target
+#       system.
+#
+# Each list item **optionally** can include the following attributes:
+#   - *weight* is useful when the entries take wildly different
+#       times to unpack (e.g. with a root FS, and one single file)
+#       and the total weight of this module should be distributed
+#       differently between the entries. (This is only relevant when
+#       there is more than one entry; by default all the entries
+#       have the same weight, 1)
+unpack:
+    -   source: /data/rootfs.fsa
+        sourcefs: fsarchiver
+        destination: "/"
+        weight: 1
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.schema.yaml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.schema.yaml
new file mode 100644
index 000000000000..e329de78a8c3
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/unpackfsc.schema.yaml
@@ -0,0 +1,19 @@
+# SPDX-FileCopyrightText: 2020 Adriaan de Groot <groot@kde.org>
+# SPDX-License-Identifier: GPL-3.0-or-later
+---
+$schema: https://json-schema.org/schema#
+$id: https://calamares.io/schemas/unpackfsc
+additionalProperties: false
+type: object
+properties:
+    unpack:
+        type: array
+        items:
+            type: object
+            additionalProperties: false
+            properties:
+                source: { type: string }
+                sourcefs: { type: string }
+                destination: { type: string }
+                weight: { type: integer, exclusiveMinimum: 0 }
+            required: [ source , sourcefs, destination ]
