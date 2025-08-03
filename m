From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] [unpackfsc] Apply coding style
Date: Sun, 03 Aug 2025 13:22:49 +0000
Message-ID: <430636.patch.adbe299a6a94@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/adbe299a6a948d1f8491dd726fd5dc5d54e6032c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/unpackfsc/FSArchiverRunner.cpp    |  9 +++--
 .../src/modules/unpackfsc/Runners.cpp         | 11 +++---
 .../src/modules/unpackfsc/UnpackFSCJob.cpp    | 39 +++++++++----------
 .../src/modules/unpackfsc/UnsquashRunner.cpp  |  1 -
 4 files changed, 29 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
index 65cbcf63bc4d..68a966201934 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/FSArchiverRunner.cpp
@@ -9,14 +9,15 @@
 
 #include "Runners.h"
 
-Calamares::JobResult FSArchiverRunner::run()
+Calamares::JobResult
+FSArchiverRunner::run()
 {
-    if (!checkSourceExists())
+    if ( !checkSourceExists() )
     {
         return Calamares::JobResult::internalError(
             tr( "Invalid fsarchiver configuration" ),
-                                                   tr( "The source archive <i>%1</i> does not exist." ).arg(m_source),
-                                                   Calamares::JobResult::InvalidConfiguration );
+            tr( "The source archive <i>%1</i> does not exist." ).arg( m_source ),
+            Calamares::JobResult::InvalidConfiguration );
     }
 
     return Calamares::JobResult::ok();
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
index 8aa49a847ef4..d35b7d2f899a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/Runners.cpp
@@ -11,15 +11,16 @@
 
 #include <QFileInfo>
 
-Runner::Runner(const QString& source, const QString& destination) : m_source(source), m_destination(destination)
+Runner::Runner( const QString& source, const QString& destination )
+    : m_source( source )
+    , m_destination( destination )
 {
 }
 
-Runner::~Runner()
-{
-}
+Runner::~Runner() {}
 
-bool Runner::checkSourceExists() const
+bool
+Runner::checkSourceExists() const
 {
     return false;
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
index 5b8f779d4c6a..9d7c646106e9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnpackFSCJob.cpp
@@ -17,17 +17,14 @@
 
 #include <memory>
 
-static const NamedEnumTable< UnpackFSCJob::Type > typeNames()
+static const NamedEnumTable< UnpackFSCJob::Type >
+typeNames()
 {
     using T = UnpackFSCJob::Type;
 
     static const NamedEnumTable< T > names {
-        { "none", T::None },
-        { "fsarchiver", T::FSArchive },
-        { "fsarchive", T::FSArchive },
-        { "fsa", T::FSArchive },
-        { "squashfs", T::Squashfs },
-        { "squash", T::Squashfs },
+        { "none", T::None },         { "fsarchiver", T::FSArchive }, { "fsarchive", T::FSArchive },
+        { "fsa", T::FSArchive },     { "squashfs", T::Squashfs },    { "squash", T::Squashfs },
         { "unsquash", T::Squashfs },
     };
 
@@ -50,19 +47,19 @@ UnpackFSCJob::prettyName() const
 Calamares::JobResult
 UnpackFSCJob::exec()
 {
-    std::unique_ptr<Runner> r;
+    std::unique_ptr< Runner > r;
     switch ( m_type )
     {
-        case Type::FSArchive:
-            r = std::make_unique<FSArchiverRunner>(m_source, m_destination);
-            break;
-        case Type::Squashfs:
-            r = std::make_unique<UnsquashRunner>(m_source, m_destination);
-            break;
-        case Type::None:
-        default:
-            cDebug() << "Nothing to do.";
-            return Calamares::JobResult::ok();
+    case Type::FSArchive:
+        r = std::make_unique< FSArchiverRunner >( m_source, m_destination );
+        break;
+    case Type::Squashfs:
+        r = std::make_unique< UnsquashRunner >( m_source, m_destination );
+        break;
+    case Type::None:
+    default:
+        cDebug() << "Nothing to do.";
+        return Calamares::JobResult::ok();
     }
 
     // progress?
@@ -72,8 +69,8 @@ UnpackFSCJob::exec()
 void
 UnpackFSCJob::setConfigurationMap( const QVariantMap& map )
 {
-    QString source = CalamaresUtils::getString(map, "source" );
-    QString sourceTypeName = CalamaresUtils::getString(map, "sourcefs" );
+    QString source = CalamaresUtils::getString( map, "source" );
+    QString sourceTypeName = CalamaresUtils::getString( map, "sourcefs" );
     if ( source.isEmpty() || sourceTypeName.isEmpty() )
     {
         cWarning() << "Skipping item with bad source data:" << map;
@@ -86,7 +83,7 @@ UnpackFSCJob::setConfigurationMap( const QVariantMap& map )
         cWarning() << "Skipping item with source type None";
         return;
     }
-    QString destination = CalamaresUtils::getString(map, "destination" );
+    QString destination = CalamaresUtils::getString( map, "destination" );
     if ( destination.isEmpty() )
     {
         cWarning() << "Skipping item with empty destination";
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
index 122c4a920a52..ce6b45f81829 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/unpackfsc/UnsquashRunner.cpp
@@ -8,4 +8,3 @@
  */
 
 #include "Runners.h"
-
