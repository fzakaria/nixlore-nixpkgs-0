From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] [mobile] Make sshd feature optional
Date: Sun, 03 Aug 2025 13:21:46 +0000
Message-ID: <430636.patch.acbb1a270b9b@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/acbb1a270b9bbe6c12a878b2044a5731d8e208a1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add featureSshd config key to hide related UI screens and skip related
logic in UsersJob.
---
 .../src/modules/mobile/Config.cpp              | 12 ++++++++++++
 .../src/modules/mobile/Config.h                |  3 +++
 .../src/modules/mobile/MobileQmlViewStep.cpp   |  3 ++-
 .../src/modules/mobile/UsersJob.cpp            | 18 ++++++++++++------
 .../src/modules/mobile/UsersJob.h              |  4 +++-
 .../src/modules/mobile/mobile.conf             |  9 +++++++++
 6 files changed, 41 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index 08cf30bf56d0..7b1c954bcbcc 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -19,6 +19,16 @@ cfgStr( const QVariantMap& cfgMap, QString key, QString defaultStr )
     return ret;
 }
 
+bool
+cfgBool( const QVariantMap& cfgMap, QString key, bool defaultBool )
+{
+    if ( cfgMap.contains( key ) )
+    {
+        return cfgMap.value( key ).toBool();
+    }
+    return defaultBool;
+}
+
 void
 Config::setConfigurationMap( const QVariantMap& cfgMap )
 {
@@ -29,6 +39,8 @@ Config::setConfigurationMap( const QVariantMap& cfgMap )
     m_version = cfgStr( cfgMap, "version", "(unknown)" );
     m_username = cfgStr( cfgMap, "username", "user" );
 
+    m_featureSshd = cfgBool( cfgMap, "featureSshd", true );
+
     m_cmdLuksFormat = cfgStr( cfgMap, "cmdLuksFormat", "cryptsetup luksFormat --use-random" );
     m_cmdLuksOpen = cfgStr( cfgMap, "cmdLuksOpen", "cryptsetup luksOpen" );
     m_cmdMkfsRoot = cfgStr( cfgMap, "cmdMkfsRoot", "mkfs.ext4 -L 'unknownOS_root'" );
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 6216cc907306..687a3bc94752 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -19,6 +19,7 @@ class Config : public QObject
     Q_PROPERTY( QString userPassword READ userPassword WRITE setUserPassword NOTIFY userPasswordChanged )
 
     /* ssh server + credentials */
+    Q_PROPERTY( bool featureSshd READ featureSshd CONSTANT FINAL )
     Q_PROPERTY( QString sshdUsername READ sshdUsername WRITE setSshdUsername NOTIFY sshdUsernameChanged )
     Q_PROPERTY( QString sshdPassword READ sshdPassword WRITE setSshdPassword NOTIFY sshdPasswordChanged )
     Q_PROPERTY( bool isSshEnabled READ isSshEnabled WRITE setIsSshEnabled )
@@ -55,6 +56,7 @@ public:
     void setUserPassword( const QString& userPassword );
 
     /* ssh server + credetials */
+    bool featureSshd() { return m_featureSshd; }
     QString sshdUsername() const { return m_sshdUsername; }
     QString sshdPassword() const { return m_sshdPassword; }
     bool isSshEnabled() { return m_isSshEnabled; }
@@ -94,6 +96,7 @@ private:
     QString m_userPassword;
 
     /* ssh server + credetials */
+    bool m_featureSshd;
     QString m_sshdUsername;
     QString m_sshdPassword;
     bool m_isSshEnabled;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
index 9be3991d6246..49c403d03331 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
@@ -54,7 +54,8 @@ MobileQmlViewStep::onLeave()
     /* Put users job in queue (should run after unpackfs) */
     m_jobs.clear();
     QString cmdSshd = m_config->isSshEnabled() ? m_config->cmdSshdEnable() : m_config->cmdSshdDisable();
-    users = new UsersJob( m_config->cmdPasswd(),
+    users = new UsersJob( m_config->featureSshd(),
+                          m_config->cmdPasswd(),
                           cmdSshd,
                           m_config->cmdSshdUseradd(),
                           m_config->isSshEnabled(),
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
index 6d2ecbcef467..a53977609d36 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
@@ -12,7 +12,8 @@
 #include <QFileInfo>
 
 
-UsersJob::UsersJob( QString cmdPasswd,
+UsersJob::UsersJob( bool featureSshd,
+                    QString cmdPasswd,
                     QString cmdSshd,
                     QString cmdSshdUseradd,
                     bool isSshEnabled,
@@ -21,6 +22,7 @@ UsersJob::UsersJob( QString cmdPasswd,
                     QString sshdUsername,
                     QString sshdPassword )
     : Calamares::Job()
+    , m_featureSshd( featureSshd )
     , m_cmdPasswd( cmdPasswd )
     , m_cmdSshd( cmdSshd )
     , m_cmdSshdUseradd( cmdSshdUseradd )
@@ -48,14 +50,18 @@ UsersJob::exec()
 
     QList< QPair< QStringList, QString > > commands = {
         { { "sh", "-c", m_cmdPasswd + " " + m_username }, m_password + "\n" + m_password + "\n" },
-        { { "sh", "-c", m_cmdSshd }, QString() },
     };
 
-    if ( m_isSshEnabled )
+    if ( m_featureSshd )
     {
-        commands.append( { { "sh", "-c", m_cmdSshdUseradd + " " + m_sshdUsername }, QString() } );
-        commands.append(
-            { { "sh", "-c", m_cmdPasswd + " " + m_sshdUsername }, m_sshdPassword + "\n" + m_sshdPassword + "\n" } );
+        commands.append( { { "sh", "-c", m_cmdSshd }, QString() } );
+
+        if ( m_isSshEnabled )
+        {
+            commands.append( { { "sh", "-c", m_cmdSshdUseradd + " " + m_sshdUsername }, QString() } );
+            commands.append(
+                { { "sh", "-c", m_cmdPasswd + " " + m_sshdUsername }, m_sshdPassword + "\n" + m_sshdPassword + "\n" } );
+        }
     }
 
     foreach ( auto command, commands )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
index 498a52140443..21c2b2488057 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
@@ -8,7 +8,8 @@ class UsersJob : public Calamares::Job
 {
     Q_OBJECT
 public:
-    UsersJob( QString cmdPasswd,
+    UsersJob( bool featureSshd,
+              QString cmdPasswd,
               QString cmdSshd,
               QString cmdSshdUseradd,
               bool isSshEnabled,
@@ -23,6 +24,7 @@ public:
     Calamares::JobList createJobs();
 
 private:
+    bool m_featureSshd;
     QString m_cmdPasswd;
     QString m_cmdSshd;
     QString m_cmdSshdUseradd;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
index eea2c83c234f..5006e8bbea47 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
@@ -30,6 +30,15 @@
 ## Partition that will be formatted and mounted (optionally with FDE) for the rootfs
 # targetDeviceRoot: "/dev/unknown"
 
+######
+### Installer Features
+######
+
+## Ask whether sshd should be enabled or not. If enabled, add a dedicated ssh
+## user with proper username and password and suggest to change to key-based
+## authentication after installation.
+# featureSshd: true
+
 #######
 ### Commands running in the installer OS
 #######
