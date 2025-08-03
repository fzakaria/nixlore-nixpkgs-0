From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] [unpackfsc] Build a proxy for handling process output
Date: Sun, 03 Aug 2025 13:22:52 +0000
Message-ID: <430636.patch.e896434a7635@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/e896434a7635e026531559a0ea41b5754a3dc75e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rearrange sources, give implementation classes their own header
- Add a *RunCommand* class to run the commands for the tools.
  Existing code in System::runCommand() does not expose any
  of the output until the process is done. This means it's
  not useful for reporting progress information. New code
  **does** do that.

Rearrange sources, split to multiple
---
 .../modules/unpackfsc/FSArchiverRunner.cpp    | 29 +++++++-
 .../src/modules/unpackfsc/FSArchiverRunner.h  | 27 +++++++
 .../src/modules/unpackfsc/Runners.cpp         | 72 +++++++++++++++++++
 .../src/modules/unpackfsc/Runners.h           | 45 +++++++-----
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    |  3 +-
 .../src/modules/unpackfsc/UnsquashRunner.cpp  |  5 +-
 .../src/modules/unpackfsc/UnsquashRunner.h    | 27 +++++++
 7 files changed, 184 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.h
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.h

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
index 68a966201934..11ced383e937 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
@@ -7,7 +7,12 @@
  *
  */
 
-#include "Runners.h"
+#include "FSArchiverRunner.h"
+
+#include "utils/Logger.h"
+
+#include <QProcess>
+
 
 Calamares::JobResult
 FSArchiverRunner::run()
@@ -20,5 +25,25 @@ FSArchiverRunner::run()
             Calamares::JobResult::InvalidConfiguration );
     }
 
-    return Calamares::JobResult::ok();
+    QString fsarchiverExecutable;
+    if ( !checkToolExists( QStringLiteral( "fsarchiver" ), fsarchiverExecutable ) )
+    {
+        return Calamares::JobResult::internalError( tr( "Missing tools" ),
+                                                    tr( "The <i>fsarchiver</i> tool is not installed on the system." ),
+                                                    Calamares::JobResult::MissingRequirements );
+    }
+
+    RunCommand r( { fsarchiverExecutable,
+                    QStringLiteral( "-v" ),
+                    QStringLiteral( "restfs" ),
+                    m_source,
+                    QStringLiteral( "id=0,dest=%1" ).arg( m_destination ) } );
+    connect( &r, &RunCommand::stdOut, this, &FSArchiverRunner::fsarchiverProgress );
+    return r.run();
+}
+
+void
+FSArchiverRunner::fsarchiverProgress( QString line )
+{
+    cDebug() << Logger::SubEntry << line;
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.h
new file mode 100644
index 000000000000..69b1fe186ed9
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.h
@@ -0,0 +1,27 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#ifndef UNPACKFSC_FSARCHIVERRUNNER_H
+#define UNPACKFSC_FSARCHIVERRUNNER_H
+
+#include "Runners.h"
+
+class FSArchiverRunner : public Runner
+{
+    Q_OBJECT
+public:
+    using Runner::Runner;
+
+    Calamares::JobResult run() override;
+
+protected Q_SLOTS:
+    void fsarchiverProgress( QString line );
+};
+
+#endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
index 166cb2958e2b..96f55017880c 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
@@ -9,7 +9,11 @@
 
 #include "Runners.h"
 
+#include "utils/CalamaresUtilsSystem.h"
+#include "utils/Logger.h"
+
 #include <QFileInfo>
+#include <QProcess>
 #include <QStandardPaths>
 
 Runner::Runner( const QString& source, const QString& destination )
@@ -33,3 +37,71 @@ Runner::checkToolExists( const QString& toolName, QString& fullPath )
     fullPath = QStandardPaths::findExecutable( toolName );
     return !fullPath.isEmpty();
 }
+
+RunCommand::~RunCommand() {}
+
+void
+RunCommand::stdOutReady()
+{
+    if ( m_process )
+    {
+        while ( m_process->canReadLine() )
+        {
+            QString s = m_process->readLine();
+            if ( !s.isEmpty() )
+            {
+                Q_EMIT stdOut( s );
+            }
+        }
+    }
+}
+
+Calamares::JobResult
+explainProcess( QProcess& process )
+{
+    if ( process.exitStatus() == QProcess::CrashExit )
+    {
+        cError() << "Process" << process.program() << "crashed.";
+        return CalamaresUtils::ProcessResult::explainProcess(
+            process.exitStatus(), process.program(), QString(), std::chrono::seconds( 0 ) );
+    }
+    if ( process.exitCode() == 0 )
+    {
+
+        return Calamares::JobResult::ok();
+    }
+    else
+    {
+        cError() << "Process" << process.program() << "returned non-zero exit code, output\n"
+                 << process.readAllStandardError();
+        return Calamares::JobResult::error( RunCommand::tr( "Command failed" ),
+                                            RunCommand::tr( "The <i>%1</i> tool returned error code %2." )
+                                                .arg( process.program(), process.exitCode() ) );
+    }
+}
+
+Calamares::JobResult
+RunCommand::run()
+{
+    QStringList arguments = m_commandLine;
+    QString toolName = arguments.takeFirst();
+
+    QProcess process;
+    process.setProgram( toolName );
+    process.setArguments( arguments );
+
+    m_process = &process;
+    connect( &process, &QProcess::readyReadStandardOutput, this, &RunCommand::stdOutReady );
+
+    process.start();
+    if ( !process.waitForStarted() )
+    {
+        return Calamares::JobResult::error( tr( "Command failed" ),
+                                            tr( "The <i>%1</i> tool could not be started." ).arg( toolName ) );
+    }
+    process.waitForFinished();
+    process.readAllStandardOutput();  // If there's any cruft left over
+    m_process = nullptr;
+
+    return explainProcess( process );
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
index b0a8add77741..4ab31166dcc8 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
@@ -14,6 +14,32 @@
 
 #include <QObject>
 
+class QProcess;
+
+class RunCommand : public QObject
+{
+    Q_OBJECT
+public:
+    RunCommand( QStringList commandLine )
+        : m_commandLine( commandLine )
+    {
+    }
+
+    ~RunCommand() override;
+
+    Calamares::JobResult run();
+
+Q_SIGNALS:
+    void stdOut( QString line );
+
+private Q_SLOTS:
+    void stdOutReady();
+
+private:
+    QStringList m_commandLine;
+    QProcess* m_process = nullptr;
+};
+
 class Runner : public QObject
 {
     Q_OBJECT
@@ -46,23 +72,4 @@ protected:
     QString m_destination;
 };
 
-// Implementation in FSArchiverRunner.cpp
-class FSArchiverRunner : public Runner
-{
-public:
-    using Runner::Runner;
-
-    Calamares::JobResult run() override;
-};
-
-// Implementation in Unsquash.cpp
-class UnsquashRunner : public Runner
-{
-public:
-    using Runner::Runner;
-
-    Calamares::JobResult run() override;
-};
-
-
 #endif
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
index 9d7c646106e9..8c4bb7416382 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -9,7 +9,8 @@
 
 #include "UnpackFSCJob.h"
 
-#include "Runners.h"
+#include "FSArchiverRunner.h"
+#include "UnsquashRunner.h"
 
 #include <utils/Logger.h>
 #include <utils/NamedEnum.h>
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
index 3c35901514a7..8cc10ab3d86a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
@@ -7,10 +7,11 @@
  *
  */
 
-#include "Runners.h"
+#include "UnsquashRunner.h"
 
 
-Calamares::JobResult UnsquashRunner::run()
+Calamares::JobResult
+UnsquashRunner::run()
 {
     return Calamares::JobResult::ok();
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.h
new file mode 100644
index 000000000000..d33ae05bd50b
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.h
@@ -0,0 +1,27 @@
+/* === This file is part of Calamares - <https://calamares.io> ===
+ *
+ *   SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ *   SPDX-License-Identifier: GPL-3.0-or-later
+ *
+ *   Calamares is Free Software: see the License-Identifier above.
+ *
+ */
+
+#ifndef UNPACKFSC_UNSQUASHRUNNER_H
+#define UNPACKFSC_UNSQUASHRUNNER_H
+
+#include "Runners.h"
+
+/** @brief Use Unsquash for extracting a filesystem
+ *
+ * NOTE: not implemented
+ */
+class UnsquashRunner : public Runner
+{
+public:
+    using Runner::Runner;
+
+    Calamares::JobResult run() override;
+};
+
+#endif
