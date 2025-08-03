From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] [unpackfsc] Start implementing fsarchive runner
Date: Sun, 03 Aug 2025 13:22:46 +0000
Message-ID: <430636.patch.8098a5d9da20@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/8098a5d9da204c8a78c1de0c8ebec2b46f7eedb1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/unpackfsc/FSArchiverRunner.cpp      | 13 +++++++++++++
 .../src/modules/unpackfsc/Runners.cpp               |  7 +++++++
 .../src/modules/unpackfsc/Runners.h                 |  8 ++++++++
 3 files changed, 28 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
index ce6b45f81829..65cbcf63bc4d 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
@@ -8,3 +8,16 @@
  */
 
 #include "Runners.h"
+
+Calamares::JobResult FSArchiverRunner::run()
+{
+    if (!checkSourceExists())
+    {
+        return Calamares::JobResult::internalError(
+            tr( "Invalid fsarchiver configuration" ),
+                                                   tr( "The source archive <i>%1</i> does not exist." ).arg(m_source),
+                                                   Calamares::JobResult::InvalidConfiguration );
+    }
+
+    return Calamares::JobResult::ok();
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
index a1bc22c8060a..8aa49a847ef4 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
@@ -9,6 +9,8 @@
 
 #include "Runners.h"
 
+#include <QFileInfo>
+
 Runner::Runner(const QString& source, const QString& destination) : m_source(source), m_destination(destination)
 {
 }
@@ -16,3 +18,8 @@ Runner::Runner(const QString& source, const QString& destination) : m_source(sou
 Runner::~Runner()
 {
 }
+
+bool Runner::checkSourceExists() const
+{
+    return false;
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
index 09c80d2e9447..bacfe88901d5 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.h
@@ -24,6 +24,12 @@ public:
 
     virtual Calamares::JobResult run() = 0;
 
+    /** @brief Check that the (configured) source file exists.
+     *
+     * Returns @c true if it's a file and readable.
+     */
+    bool checkSourceExists() const;
+
 Q_SIGNALS:
     // Progress?
 
@@ -32,6 +38,7 @@ protected:
     QString m_destination;
 };
 
+// Implementation in FSArchiverRunner.cpp
 class FSArchiverRunner : public Runner
 {
 public:
@@ -40,6 +47,7 @@ public:
     Calamares::JobResult run() override;
 };
 
+// Implementation in Unsquash.cpp
 class UnsquashRunner : public Runner
 {
 public:
