From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] [unpackfsc] Add stubs for calling the external tools.
Date: Sun, 03 Aug 2025 13:22:44 +0000
Message-ID: <430636.patch.15d499f7b167@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/15d499f7b1670522d28fe3e7dbada693eae89d69
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't the right way to do it: there is no possibility to
report progress or let the tool run asynchronously.
---
 .../src/modules/unpackfsc/CMakeLists.txt      |  4 ++
 .../modules/unpackfsc/FSArchiverRunner.cpp    | 10 ++++
 .../src/modules/unpackfsc/Runners.cpp         | 18 +++++++
 .../src/modules/unpackfsc/Runners.h           | 52 +++++++++++++++++++
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    | 22 +++++++-
 .../src/modules/unpackfsc/UnsquashRunner.cpp  | 11 ++++
 6 files changed, 116 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
index c46dfeddbc54..801bcc9b947b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/CMakeLists.txt
@@ -6,5 +6,9 @@ calamares_add_plugin( unpackfsc
     EXPORT_MACRO PLUGINDLLEXPORT_PRO
     SOURCES
         UnpackFSCJob.cpp
+        # The workers for differently-packed filesystems
+        Runners.cpp
+        FSArchiverRunner.cpp
+        UnsquashRunner.cpp
     SHARED_LIB
 )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
new file mode 100644
index 000000000000..ce6b45f81829
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
@@ -0,0 +1,10 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#include "Runners.h"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
new file mode 100644
index 000000000000..a1bc22c8060a
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
@@ -0,0 +1,18 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#include "Runners.h"
+
+Runner::Runner(const QString& source, const QString& destination) : m_source(source), m_destination(destination)
+{
+}
+
+Runner::~Runner()
+{
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
new file mode 100644
index 000000000000..09c80d2e9447
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
@@ -0,0 +1,52 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#ifndef UNPACKFSC_RUNNERS_H
+#define UNPACKFSC_RUNNERS_H
+
+#include <Job.h>
+
+#include <QObject>
+
+class Runner : public QObject
+{
+    Q_OBJECT
+
+public:
+    Runner( const QString& source, const QString& destination );
+    ~Runner() override;
+
+    virtual Calamares::JobResult run() = 0;
+
+Q_SIGNALS:
+    // Progress?
+
+protected:
+    QString m_source;
+    QString m_destination;
+};
+
+class FSArchiverRunner : public Runner
+{
+public:
+    using Runner::Runner;
+
+    Calamares::JobResult run() override;
+};
+
+class UnsquashRunner : public Runner
+{
+public:
+    using Runner::Runner;
+
+    Calamares::JobResult run() override;
+};
+
+
+#endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
index 0c38bb5c19aa..5b8f779d4c6a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -9,10 +9,14 @@
 
 #include "UnpackFSCJob.h"
 
+#include "Runners.h"
+
 #include <utils/Logger.h>
 #include <utils/NamedEnum.h>
 #include <utils/Variant.h>
 
+#include <memory>
+
 static const NamedEnumTable< UnpackFSCJob::Type > typeNames()
 {
     using T = UnpackFSCJob::Type;
@@ -46,7 +50,23 @@ UnpackFSCJob::prettyName() const
 Calamares::JobResult
 UnpackFSCJob::exec()
 {
-    return Calamares::JobResult::ok();
+    std::unique_ptr<Runner> r;
+    switch ( m_type )
+    {
+        case Type::FSArchive:
+            r = std::make_unique<FSArchiverRunner>(m_source, m_destination);
+            break;
+        case Type::Squashfs:
+            r = std::make_unique<UnsquashRunner>(m_source, m_destination);
+            break;
+        case Type::None:
+        default:
+            cDebug() << "Nothing to do.";
+            return Calamares::JobResult::ok();
+    }
+
+    // progress?
+    return r->run();
 }
 
 void
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
new file mode 100644
index 000000000000..122c4a920a52
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
@@ -0,0 +1,11 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#include "Runners.h"
+
