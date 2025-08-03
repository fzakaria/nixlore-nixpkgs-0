From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] [mobile] *Job: 'const QString&' for args
Date: Sun, 03 Aug 2025 13:21:55 +0000
Message-ID: <430636.patch.f960eb6f4a59@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/f960eb6f4a59e23271dfe6b42c0f87fc25c0294e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/calamares/calamares-extensions/pull/6#discussion_r545049605
---
 .../src/modules/mobile/PartitionJob.cpp            | 10 +++++-----
 .../src/modules/mobile/PartitionJob.h              | 10 +++++-----
 .../src/modules/mobile/UsersJob.cpp                | 14 +++++++-------
 .../src/modules/mobile/UsersJob.h                  | 14 +++++++-------
 4 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index d5a0d3132fd7..fa765d30a596 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -12,11 +12,11 @@
 #include <QFileInfo>
 
 
-PartitionJob::PartitionJob( QString cmdLuksFormat,
-                            QString cmdLuksOpen,
-                            QString cmdMkfsRoot,
-                            QString cmdMount,
-                            QString targetDeviceRoot,
+PartitionJob::PartitionJob( const QString& cmdLuksFormat,
+                            const QString& cmdLuksOpen,
+                            const QString& cmdMkfsRoot,
+                            const QString& cmdMount,
+                            const QString& targetDeviceRoot,
                             bool isFdeEnabled,
                             const QString& password )
     : Calamares::Job()
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
index b1ca59e9a47b..3c0d2fc74647 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
@@ -8,11 +8,11 @@ class PartitionJob : public Calamares::Job
 {
     Q_OBJECT
 public:
-    PartitionJob( QString cmdLuksFormat,
-                  QString cmdLuksOpen,
-                  QString cmdMkfsRoot,
-                  QString cmdMount,
-                  QString targetDeviceRoot,
+    PartitionJob( const QString& cmdLuksFormat,
+                  const QString& cmdLuksOpen,
+                  const QString& cmdMkfsRoot,
+                  const QString& cmdMount,
+                  const QString& targetDeviceRoot,
                   bool isFdeEnabled,
                   const QString& password );
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
index a53977609d36..9dc382da7ab3 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
@@ -13,14 +13,14 @@
 
 
 UsersJob::UsersJob( bool featureSshd,
-                    QString cmdPasswd,
-                    QString cmdSshd,
-                    QString cmdSshdUseradd,
+                    const QString& cmdPasswd,
+                    const QString& cmdSshd,
+                    const QString& cmdSshdUseradd,
                     bool isSshEnabled,
-                    QString username,
-                    QString password,
-                    QString sshdUsername,
-                    QString sshdPassword )
+                    const QString& username,
+                    const QString& password,
+                    const QString& sshdUsername,
+                    const QString& sshdPassword )
     : Calamares::Job()
     , m_featureSshd( featureSshd )
     , m_cmdPasswd( cmdPasswd )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
index 21c2b2488057..c1016690aa13 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
@@ -9,14 +9,14 @@ class UsersJob : public Calamares::Job
     Q_OBJECT
 public:
     UsersJob( bool featureSshd,
-              QString cmdPasswd,
-              QString cmdSshd,
-              QString cmdSshdUseradd,
+              const QString& cmdPasswd,
+              const QString& cmdSshd,
+              const QString& cmdSshdUseradd,
               bool isSshEnabled,
-              QString username,
-              QString password,
-              QString sshdUsername,
-              QString sshdPassword );
+              const QString& username,
+              const QString& password,
+              const QString& sshdUsername,
+              const QString& sshdPassword );
 
     QString prettyName() const override;
     Calamares::JobResult exec() override;
