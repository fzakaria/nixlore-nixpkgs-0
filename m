From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] [mobile] Apply coding style
Date: Sun, 03 Aug 2025 13:22:14 +0000
Message-ID: <430636.patch.316ae1b9bcef@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/316ae1b9bcefc034817478e964df94e913ed487d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/Config.cpp                         | 8 +++++---
 .../src/modules/mobile/PartitionJob.cpp                   | 2 +-
 .../src/modules/mobile/PartitionJob.h                     | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index 35d6d59905e8..772f8d4ec896 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -90,7 +90,7 @@ Config::runPartitionJobThenLeave( bool b )
     }
     else
     {
-        v->onInstallationFailed( "Unknown filesystem: '" + m_fsType + "'", "");
+        v->onInstallationFailed( "Unknown filesystem: '" + m_fsType + "'", "" );
     }
     /* HACK: run partition job
      * The "mobile" module has two jobs, the partition job and the users job.
@@ -172,14 +172,16 @@ Config::setInstallFromExternalToInternal( const bool val )
 void
 Config::setFsType( int idx )
 {
-    if ( idx >= 0 && idx < m_fsList.length() ) {
+    if ( idx >= 0 && idx < m_fsList.length() )
+    {
         setFsType( m_fsList[ idx ] );
     }
 }
 void
 Config::setFsType( const QString& fsType )
 {
-    if ( fsType != m_fsType ) {
+    if ( fsType != m_fsType )
+    {
         m_fsType = fsType;
         emit fsTypeChanged( m_fsType );
     }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index 1ebdfcf5f606..38ca1ae53f6f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -21,7 +21,7 @@ PartitionJob::PartitionJob( const QString& cmdInternalStoragePrepare,
                             const QString& targetDeviceRootInternal,
                             bool installFromExternalToInternal,
                             bool isFdeEnabled,
-                            const QString& password)
+                            const QString& password )
     : Calamares::Job()
     , m_cmdInternalStoragePrepare( cmdInternalStoragePrepare )
     , m_cmdLuksFormat( cmdLuksFormat )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
index 90eb4d395da9..e265abd3b0c0 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
@@ -17,7 +17,7 @@ public:
                   const QString& targetDeviceRootInternal,
                   bool installFromExternalToInternal,
                   bool isFdeEnabled,
-                  const QString& password);
+                  const QString& password );
 
     QString prettyName() const override;
     Calamares::JobResult exec() override;
