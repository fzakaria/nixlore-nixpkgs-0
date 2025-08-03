From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Import os-* modules from the main repo
Date: Sun, 03 Aug 2025 13:22:19 +0000
Message-ID: <430636.patch.94cfc197c3ce@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/94cfc197c3cefc4d7d244d1f172772da07e7e9f6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The os-* branch was started to add some os-specific modules
to the main Calamares repo. Now that calamares-extensions
has its own release cycle and a reason-to-be beyond examples,
those modules are more suitable here than in the main repo.

Both modules are stubs; development did not get very far.
---
 .../src/modules/os-freebsd/CMakeLists.txt     | 21 +++++
 .../src/modules/os-freebsd/FreeBSDJob.cpp     | 58 +++++++++++++
 .../src/modules/os-freebsd/FreeBSDJob.h       | 39 +++++++++
 .../src/modules/os-nixos/main.py              | 83 +++++++++++++++++++
 .../src/modules/os-nixos/module.desc          |  5 ++
 5 files changed, 206 insertions(+)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.cpp
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.h
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/main.py
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/module.desc

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
new file mode 100644
index 000000000000..c3a6292d95f0
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
@@ -0,0 +1,21 @@
+# The OS-FreeBSD module does "all the things" in a FreeBSD installation.
+# Since the other modules -- users, fstab, grub, pretty much all of them
+# -- are Linux-specific, it doesn't make much sense to fork each of them
+# or provide alternatives, so instead we have one module that completes
+# a FreeBSD installation based on the GlobalStorage values set by
+# Calamares viewmodules.
+#
+#   SPDX-FileCopyrightText: 2019 Adriaan de Groot <groot@kde.org>
+#   SPDX-License-Identifier: GPL-3.0-or-later
+#   License-Filename: LICENSE
+#
+
+calamares_add_plugin( os-freebsd
+    TYPE job
+    EXPORT_MACRO PLUGINDLLEXPORT_PRO
+    SOURCES
+        FreeBSDJob.cpp
+    LINK_PRIVATE_LIBRARIES
+        calamares
+    SHARED_LIB
+)
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.cpp
new file mode 100644
index 000000000000..8e845e885dc9
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.cpp
@@ -0,0 +1,58 @@
+/* === This file is part of Calamares - <https://github.com/calamares> ===
+ *
+ *   SPDX-FileCopyrightText: 2019 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *   License-Filename: LICENSE
+ */
+
+#include "FreeBSDJob.h"
+
+#include "CalamaresVersion.h"
+#include "GlobalStorage.h"
+#include "JobQueue.h"
+#include "utils/Logger.h"
+
+#include <QDateTime>
+#include <QProcess>
+#include <QThread>
+
+
+FreeBSDJob::FreeBSDJob( QObject* parent )
+    : Calamares::CppJob( parent )
+{
+}
+
+
+FreeBSDJob::~FreeBSDJob() {}
+
+
+QString
+FreeBSDJob::prettyName() const
+{
+    return tr( "FreeBSD Installation Job" );
+}
+
+Calamares::JobResult
+FreeBSDJob::exec()
+{
+    emit progress( 0.1 );
+    cDebug() << "[FREEBSD]";
+
+    Calamares::JobQueue::instance()->globalStorage()->debugDump();
+    emit progress( 0.5 );
+
+    QThread::sleep( 3 );
+    emit progress( 1.0 );
+
+    return Calamares::JobResult::ok();
+}
+
+
+void
+FreeBSDJob::setConfigurationMap( const QVariantMap& configurationMap )
+{
+    // TODO: actually fetch something from that configuration
+    m_configurationMap = configurationMap;
+}
+
+CALAMARES_PLUGIN_FACTORY_DEFINITION( FreeBSDJobFactory, registerPlugin< FreeBSDJob >(); )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.h
new file mode 100644
index 000000000000..5f39f08e292b
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/FreeBSDJob.h
@@ -0,0 +1,39 @@
+/* === This file is part of Calamares - <https://github.com/calamares> ===
+ *
+ *   SPDX-FileCopyrightText: 2019 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *   License-Filename: LICENSE
+ */
+
+#ifndef FREEBSDJOB_H
+#define FREEBSDJOB_H
+
+#include "CppJob.h"
+#include "DllMacro.h"
+#include "utils/PluginFactory.h"
+
+#include <QObject>
+#include <QVariantMap>
+
+
+class PLUGINDLLEXPORT FreeBSDJob : public Calamares::CppJob
+{
+    Q_OBJECT
+
+public:
+    explicit FreeBSDJob( QObject* parent = nullptr );
+    virtual ~FreeBSDJob() override;
+
+    QString prettyName() const override;
+
+    Calamares::JobResult exec() override;
+
+    void setConfigurationMap( const QVariantMap& configurationMap ) override;
+
+private:
+    QVariantMap m_configurationMap;
+};
+
+CALAMARES_PLUGIN_FACTORY_DECLARATION( FreeBSDJobFactory )
+
+#endif  // FREEBSDJOB_H
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/main.py
new file mode 100644
index 000000000000..419467821503
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/main.py
@@ -0,0 +1,83 @@
+#!/usr/bin/env python3
+# -*- coding: utf-8 -*-
+#
+# === This file is part of Calamares - <https://github.com/calamares> ===
+#
+#   Calamares is free software: you can redistribute it and/or modify
+#   it under the terms of the GNU General Public License as published by
+#   the Free Software Foundation, either version 3 of the License, or
+#   (at your option) any later version.
+#
+#   Calamares is distributed in the hope that it will be useful,
+#   but WITHOUT ANY WARRANTY; without even the implied warranty of
+#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
+#   GNU General Public License for more details.
+#
+#   You should have received a copy of the GNU General Public License
+#   along with Calamares. If not, see <http://www.gnu.org/licenses/>.
+#
+#   SPDX-FileCopyrightText: 2019 Adriaan de Groot <groot@kde.org>
+#   SPDX-License-Identifier: GPL-3.0-or-later
+#   License-Filename: LICENSE
+#
+
+"""
+=== NixOS Configuration
+
+NixOS has its own "do all the things" configuration file which
+declaratively handles what things need to be done in the target
+system, and it has an existing tool to "execute" that declarative
+specification. This module takes configuration values set by
+Calamares viewmodules (e.g. the users module) and puts
+them into the configuration file in the target system,
+and then runs the necessary NixOS specific tools.
+"""
+
+import libcalamares
+import os
+from time import gmtime, strftime, sleep
+
+import gettext
+_ = gettext.translation("calamares-python",
+                        localedir=libcalamares.utils.gettext_path(),
+                        languages=libcalamares.utils.gettext_languages(),
+                        fallback=True).gettext
+
+
+def pretty_name():
+    return _("NixOS Configuration.")
+
+
+def run():
+    """NixOS Configuration."""
+    libcalamares.utils.debug("LocaleDir=" +
+                             str(libcalamares.utils.gettext_path()))
+    libcalamares.utils.debug("Languages=" +
+                             str(libcalamares.utils.gettext_languages()))
+
+    # TODO: probably want to use the job configuration
+    #       with a key "stage" to distinguish generate-config
+    #       from execute-config; maybe it wants an "all" as well
+    #       to do both.
+    accumulator = "*** Job configuration\n"
+    accumulator += str(libcalamares.job.configuration)
+    libcalamares.utils.debug(accumulator)
+
+    accumulator = "*** GlobalStorage configuration\n"
+    accumulator += "count: " + str(libcalamares.globalstorage.count()) + "\n"
+    accumulator += "keys: {}\n".format(str(libcalamares.globalstorage.keys()))
+    libcalamares.utils.debug(accumulator)
+
+    libcalamares.utils.debug("Run NixOS tools.")
+
+    libcalamares.job.setprogress( 0.1 )
+    sleep(1)
+    libcalamares.job.setprogress( 0.5 )
+    sleep(1)
+    libcalamares.job.setprogress( 1.0 )
+
+    sleep(3)
+
+    # To indicate an error, return a tuple of:
+    # (message, detailed-error-message)
+    return None
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/module.desc b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/module.desc
new file mode 100644
index 000000000000..3135379071db
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-nixos/module.desc
@@ -0,0 +1,5 @@
+---
+type:       "job"
+name:       "os-nixos"
+interface:  "python"
+script:     "main.py"
