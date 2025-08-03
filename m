From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Apply coding-style
Date: Sun, 03 Aug 2025 13:21:39 +0000
Message-ID: <430636.patch.c58a5be2d0ab@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/c58a5be2d0abe7460d467e0211c33aee20d4583f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/Config.cpp             | 48 +++++------
 .../src/modules/mobile/Config.h               | 28 +++----
 .../src/modules/mobile/MobileQmlViewStep.cpp  |  6 +-
 .../src/modules/mobile/PartitionJob.cpp       | 82 ++++++++++---------
 .../src/modules/mobile/PartitionJob.h         |  9 +-
 .../src/modules/mobile/UsersJob.cpp           | 61 ++++++++------
 .../src/modules/mobile/UsersJob.h             | 10 ++-
 7 files changed, 131 insertions(+), 113 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index c53bfa987d52..08cf30bf56d0 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -9,11 +9,12 @@ Config::Config( QObject* parent )
 }
 
 QString
-cfgStr(const QVariantMap& cfgMap, QString key, QString defaultStr)
+cfgStr( const QVariantMap& cfgMap, QString key, QString defaultStr )
 {
-    QString ret = cfgMap.value(key).toString();
-    if ( ret.isEmpty() ) {
-	return defaultStr;
+    QString ret = cfgMap.value( key ).toString();
+    if ( ret.isEmpty() )
+    {
+        return defaultStr;
     }
     return ret;
 }
@@ -21,42 +22,41 @@ cfgStr(const QVariantMap& cfgMap, QString key, QString defaultStr)
 void
 Config::setConfigurationMap( const QVariantMap& cfgMap )
 {
-    m_osName = cfgStr(cfgMap, "osName", "(unknown)");
-    m_arch = cfgStr(cfgMap, "arch", "(unknown)");
-    m_device = cfgStr(cfgMap, "device", "(unknown)");
-    m_userInterface = cfgStr(cfgMap, "userInterface", "(unknown)");
-    m_version = cfgStr(cfgMap, "version", "(unknown)");
-    m_username = cfgStr(cfgMap, "username", "user");
+    m_osName = cfgStr( cfgMap, "osName", "(unknown)" );
+    m_arch = cfgStr( cfgMap, "arch", "(unknown)" );
+    m_device = cfgStr( cfgMap, "device", "(unknown)" );
+    m_userInterface = cfgStr( cfgMap, "userInterface", "(unknown)" );
+    m_version = cfgStr( cfgMap, "version", "(unknown)" );
+    m_username = cfgStr( cfgMap, "username", "user" );
 
-    m_cmdLuksFormat = cfgStr(cfgMap, "cmdLuksFormat",
-	"cryptsetup luksFormat --use-random");
-    m_cmdLuksOpen = cfgStr(cfgMap, "cmdLuksOpen", "cryptsetup luksOpen");
-    m_cmdMkfsRoot = cfgStr(cfgMap, "cmdMkfsRoot", "mkfs.ext4 -L 'unknownOS_root'");
-    m_cmdMount = cfgStr(cfgMap, "cmdMount", "mount");
-    m_targetDeviceRoot = cfgStr(cfgMap, "targetDeviceRoot", "/dev/unknown");
+    m_cmdLuksFormat = cfgStr( cfgMap, "cmdLuksFormat", "cryptsetup luksFormat --use-random" );
+    m_cmdLuksOpen = cfgStr( cfgMap, "cmdLuksOpen", "cryptsetup luksOpen" );
+    m_cmdMkfsRoot = cfgStr( cfgMap, "cmdMkfsRoot", "mkfs.ext4 -L 'unknownOS_root'" );
+    m_cmdMount = cfgStr( cfgMap, "cmdMount", "mount" );
+    m_targetDeviceRoot = cfgStr( cfgMap, "targetDeviceRoot", "/dev/unknown" );
 
-    m_cmdPasswd = cfgStr(cfgMap, "cmdPasswd", "passwd");
-    m_cmdSshdEnable = cfgStr(cfgMap, "cmdSshdEnable", "systemctl enable sshd.service");
-    m_cmdSshdDisable = cfgStr(cfgMap, "cmdSshdDisable", "systemctl disable sshd.service");
-    m_cmdSshdUseradd = cfgStr(cfgMap, "cmdSshdUseradd", "useradd -G wheel -m");
+    m_cmdPasswd = cfgStr( cfgMap, "cmdPasswd", "passwd" );
+    m_cmdSshdEnable = cfgStr( cfgMap, "cmdSshdEnable", "systemctl enable sshd.service" );
+    m_cmdSshdDisable = cfgStr( cfgMap, "cmdSshdDisable", "systemctl disable sshd.service" );
+    m_cmdSshdUseradd = cfgStr( cfgMap, "cmdSshdUseradd", "useradd -G wheel -m" );
 }
 
 void
-Config::setUserPassword( const QString &userPassword )
+Config::setUserPassword( const QString& userPassword )
 {
     m_userPassword = userPassword;
     emit userPasswordChanged( m_userPassword );
 }
 
 void
-Config::setSshdUsername( const QString &sshdUsername )
+Config::setSshdUsername( const QString& sshdUsername )
 {
     m_sshdUsername = sshdUsername;
     emit sshdUsernameChanged( m_sshdUsername );
 }
 
 void
-Config::setSshdPassword( const QString &sshdPassword )
+Config::setSshdPassword( const QString& sshdPassword )
 {
     m_sshdPassword = sshdPassword;
     emit sshdPasswordChanged( m_sshdPassword );
@@ -69,7 +69,7 @@ Config::setIsSshEnabled( const bool isSshEnabled )
 }
 
 void
-Config::setFdePassword( const QString &fdePassword )
+Config::setFdePassword( const QString& fdePassword )
 {
     m_fdePassword = fdePassword;
     emit fdePasswordChanged( m_fdePassword );
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 3dd1c57af3fc..6216cc907306 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -16,19 +16,15 @@ class Config : public QObject
 
     /* default user */
     Q_PROPERTY( QString username READ username CONSTANT FINAL )
-    Q_PROPERTY( QString userPassword READ userPassword WRITE setUserPassword
-                NOTIFY userPasswordChanged)
+    Q_PROPERTY( QString userPassword READ userPassword WRITE setUserPassword NOTIFY userPasswordChanged )
 
     /* ssh server + credentials */
-    Q_PROPERTY( QString sshdUsername READ sshdUsername WRITE setSshdUsername
-                NOTIFY sshdUsernameChanged)
-    Q_PROPERTY( QString sshdPassword READ sshdPassword WRITE setSshdPassword
-                NOTIFY sshdPasswordChanged)
+    Q_PROPERTY( QString sshdUsername READ sshdUsername WRITE setSshdUsername NOTIFY sshdUsernameChanged )
+    Q_PROPERTY( QString sshdPassword READ sshdPassword WRITE setSshdPassword NOTIFY sshdPasswordChanged )
     Q_PROPERTY( bool isSshEnabled READ isSshEnabled WRITE setIsSshEnabled )
 
     /* full disk encryption */
-    Q_PROPERTY( QString fdePassword READ fdePassword WRITE setFdePassword
-                NOTIFY fdePasswordChanged)
+    Q_PROPERTY( QString fdePassword READ fdePassword WRITE setFdePassword NOTIFY fdePasswordChanged )
     Q_PROPERTY( bool isFdeEnabled READ isFdeEnabled WRITE setIsFdeEnabled )
 
     /* partition job */
@@ -56,20 +52,20 @@ public:
     /* default user */
     QString username() const { return m_username; }
     QString userPassword() const { return m_userPassword; }
-    void setUserPassword( const QString &userPassword );
+    void setUserPassword( const QString& userPassword );
 
     /* ssh server + credetials */
     QString sshdUsername() const { return m_sshdUsername; }
     QString sshdPassword() const { return m_sshdPassword; }
     bool isSshEnabled() { return m_isSshEnabled; }
-    void setSshdUsername( const QString &sshdUsername );
-    void setSshdPassword( const QString &sshdPassword );
+    void setSshdUsername( const QString& sshdUsername );
+    void setSshdPassword( const QString& sshdPassword );
     void setIsSshEnabled( bool isSshEnabled );
 
     /* full disk encryption */
     QString fdePassword() const { return m_fdePassword; }
     bool isFdeEnabled() { return m_isFdeEnabled; }
-    void setFdePassword( const QString &fdePassword );
+    void setFdePassword( const QString& fdePassword );
     void setIsFdeEnabled( bool isFdeEnabled );
 
     /* partition job */
@@ -121,13 +117,13 @@ private:
 
 signals:
     /* default user */
-    void userPasswordChanged ( QString userPassword );
+    void userPasswordChanged( QString userPassword );
 
     /* ssh server + credetials */
-    void sshdUsernameChanged ( QString sshdUsername );
-    void sshdPasswordChanged ( QString sshdPassword );
+    void sshdUsernameChanged( QString sshdUsername );
+    void sshdPasswordChanged( QString sshdPassword );
     /* isSshEnabled doesn't need a signal, we don't read it from QML */
 
     /* full disk encryption */
-    void fdePasswordChanged ( QString fdePassword );
+    void fdePasswordChanged( QString fdePassword );
 };
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
index 4f43249ae5b3..9be3991d6246 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
@@ -47,13 +47,13 @@ MobileQmlViewStep::onLeave()
                                   m_config->fdePassword() );
     Calamares::JobResult res = partition->exec();
     if ( !res )
+    {
         cError() << "PARTITION JOB FAILED: " << res.message();
+    }
 
     /* Put users job in queue (should run after unpackfs) */
     m_jobs.clear();
-    QString cmdSshd = m_config->isSshEnabled()
-        ? m_config->cmdSshdEnable()
-        : m_config->cmdSshdDisable();
+    QString cmdSshd = m_config->isSshEnabled() ? m_config->cmdSshdEnable() : m_config->cmdSshdDisable();
     users = new UsersJob( m_config->cmdPasswd(),
                           cmdSshd,
                           m_config->cmdSshdUseradd(),
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index 47eb33d76972..d5a0d3132fd7 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -12,18 +12,21 @@
 #include <QFileInfo>
 
 
-PartitionJob::PartitionJob( QString cmdLuksFormat, QString cmdLuksOpen,
-                            QString cmdMkfsRoot, QString cmdMount,
+PartitionJob::PartitionJob( QString cmdLuksFormat,
+                            QString cmdLuksOpen,
+                            QString cmdMkfsRoot,
+                            QString cmdMount,
                             QString targetDeviceRoot,
-                            bool isFdeEnabled, const QString& password )
+                            bool isFdeEnabled,
+                            const QString& password )
     : Calamares::Job()
-    , m_cmdLuksFormat (cmdLuksFormat)
-    , m_cmdLuksOpen (cmdLuksOpen)
-    , m_cmdMkfsRoot (cmdMkfsRoot)
-    , m_cmdMount (cmdMount)
-    , m_targetDeviceRoot (targetDeviceRoot)
-    , m_isFdeEnabled (isFdeEnabled)
-    , m_password (password)
+    , m_cmdLuksFormat( cmdLuksFormat )
+    , m_cmdLuksOpen( cmdLuksOpen )
+    , m_cmdMkfsRoot( cmdMkfsRoot )
+    , m_cmdMount( cmdMount )
+    , m_targetDeviceRoot( targetDeviceRoot )
+    , m_isFdeEnabled( isFdeEnabled )
+    , m_password( password )
 {
 }
 
@@ -38,7 +41,7 @@ PartitionJob::prettyName() const
    The code is similar to modules/partition/jobs/FillGlobalStorageJob.cpp in
    Calamares. */
 void
-FillGlobalStorage(const QString device, const QString pathMount)
+FillGlobalStorage( const QString device, const QString pathMount )
 {
     using namespace Calamares;
 
@@ -47,7 +50,7 @@ FillGlobalStorage(const QString device, const QString pathMount)
     QVariantMap partition;
 
     /* See mapForPartition() in FillGlobalStorageJob.cpp */
-    partition[ "device"] = device;
+    partition[ "device" ] = device;
     partition[ "mountPoint" ] = "/";
     partition[ "claimed" ] = true;
 
@@ -58,8 +61,8 @@ FillGlobalStorage(const QString device, const QString pathMount)
     partition[ "fs" ] = "";
 
     partitions << partition;
-    gs->insert( "partitions", partitions);
-    gs->insert( "rootMountPoint", pathMount);
+    gs->insert( "partitions", partitions );
+    gs->insert( "rootMountPoint", pathMount );
 }
 
 Calamares::JobResult
@@ -75,40 +78,45 @@ PartitionJob::exec()
     QString passwordStdin = m_password + "\n";
     QString dev = m_targetDeviceRoot;
 
-    QList< QPair<QStringList, QString> > commands = {
-        {{"mkdir", "-p", pathMount}, QString()},
+    QList< QPair< QStringList, QString > > commands = {
+        { { "mkdir", "-p", pathMount }, QString() },
     };
 
-    if ( m_isFdeEnabled ) {
-        commands.append({
-            {{"sh", "-c", m_cmdLuksFormat + " " + dev}, passwordStdin},
-            {{"sh", "-c", m_cmdLuksOpen + " " + dev + " " + cryptName}, passwordStdin},
-            {{"sh", "-c", m_cmdMkfsRoot + " " + cryptDev}, QString()},
-            {{"sh", "-c", m_cmdMount + " " + cryptDev + " " + pathMount}, QString()},
-        });
-    } else {
-        commands.append({
-            {{"sh", "-c", m_cmdMkfsRoot + " " + dev}, QString()},
-            {{"sh", "-c", m_cmdMount + " " + dev + " " + pathMount}, QString()}
-        });
+    if ( m_isFdeEnabled )
+    {
+        commands.append( {
+            { { "sh", "-c", m_cmdLuksFormat + " " + dev }, passwordStdin },
+            { { "sh", "-c", m_cmdLuksOpen + " " + dev + " " + cryptName }, passwordStdin },
+            { { "sh", "-c", m_cmdMkfsRoot + " " + cryptDev }, QString() },
+            { { "sh", "-c", m_cmdMount + " " + cryptDev + " " + pathMount }, QString() },
+        } );
+    }
+    else
+    {
+        commands.append( { { { "sh", "-c", m_cmdMkfsRoot + " " + dev }, QString() },
+                           { { "sh", "-c", m_cmdMount + " " + dev + " " + pathMount }, QString() } } );
     }
 
-    foreach( auto command, commands ) {
+    foreach ( auto command, commands )
+    {
         const QStringList args = command.first;
         const QString stdInput = command.second;
         const QString pathRoot = "/";
 
-        ProcessResult res = System::runCommand( System::RunLocation::RunInHost,
-                                                args, pathRoot, stdInput,
-                                                chrono::seconds( 120 ) );
-        if ( res.getExitCode() ) {
+        ProcessResult res
+            = System::runCommand( System::RunLocation::RunInHost, args, pathRoot, stdInput, chrono::seconds( 120 ) );
+        if ( res.getExitCode() )
+        {
             return JobResult::error( "Command failed:<br><br>"
-                                     "'" + args.join(" ") + "'<br><br>"
-                                     " with output:<br><br>"
-                                     "'" + res.getOutput() + "'");
+                                     "'"
+                                     + args.join( " " )
+                                     + "'<br><br>"
+                                       " with output:<br><br>"
+                                       "'"
+                                     + res.getOutput() + "'" );
         }
     }
 
-    FillGlobalStorage(m_isFdeEnabled ? cryptDev : dev, pathMount);
+    FillGlobalStorage( m_isFdeEnabled ? cryptDev : dev, pathMount );
     return JobResult::ok();
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
index bc08a952f8a3..b1ca59e9a47b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
@@ -8,10 +8,13 @@ class PartitionJob : public Calamares::Job
 {
     Q_OBJECT
 public:
-    PartitionJob( QString cmdLuksFormat, QString cmdLuksOpen,
-                  QString cmdMkfsRoot, QString cmdMount,
+    PartitionJob( QString cmdLuksFormat,
+                  QString cmdLuksOpen,
+                  QString cmdMkfsRoot,
+                  QString cmdMount,
                   QString targetDeviceRoot,
-                  bool isFdeEnabled, const QString& password );
+                  bool isFdeEnabled,
+                  const QString& password );
 
     QString prettyName() const override;
     Calamares::JobResult exec() override;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
index 447cacdcc500..6d2ecbcef467 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
@@ -12,19 +12,23 @@
 #include <QFileInfo>
 
 
-UsersJob::UsersJob( QString cmdPasswd, QString cmdSshd, QString cmdSshdUseradd,
+UsersJob::UsersJob( QString cmdPasswd,
+                    QString cmdSshd,
+                    QString cmdSshdUseradd,
                     bool isSshEnabled,
-                    QString username, QString password,
-                    QString sshdUsername, QString sshdPassword )
+                    QString username,
+                    QString password,
+                    QString sshdUsername,
+                    QString sshdPassword )
     : Calamares::Job()
-    , m_cmdPasswd (cmdPasswd)
-    , m_cmdSshd (cmdSshd)
-    , m_cmdSshdUseradd (cmdSshdUseradd)
-    , m_isSshEnabled (isSshEnabled)
-    , m_username (username)
-    , m_password (password)
-    , m_sshdUsername (sshdUsername)
-    , m_sshdPassword (sshdPassword)
+    , m_cmdPasswd( cmdPasswd )
+    , m_cmdSshd( cmdSshd )
+    , m_cmdSshdUseradd( cmdSshdUseradd )
+    , m_isSshEnabled( isSshEnabled )
+    , m_username( username )
+    , m_password( password )
+    , m_sshdUsername( sshdUsername )
+    , m_sshdPassword( sshdPassword )
 {
 }
 
@@ -42,32 +46,35 @@ UsersJob::exec()
     using namespace CalamaresUtils;
     using namespace std;
 
-    QList< QPair<QStringList, QString> > commands = {
-        { {"sh", "-c", m_cmdPasswd + " " + m_username}, m_password + "\n" + m_password + "\n" },
-        { {"sh", "-c", m_cmdSshd}, QString()},
+    QList< QPair< QStringList, QString > > commands = {
+        { { "sh", "-c", m_cmdPasswd + " " + m_username }, m_password + "\n" + m_password + "\n" },
+        { { "sh", "-c", m_cmdSshd }, QString() },
     };
 
-    if (m_isSshEnabled) {
-        commands.append({{"sh", "-c", m_cmdSshdUseradd + " " + m_sshdUsername},
-                         QString()});
-        commands.append({{"sh", "-c", m_cmdPasswd + " " + m_sshdUsername},
-                         m_sshdPassword + "\n" + m_sshdPassword + "\n"});
+    if ( m_isSshEnabled )
+    {
+        commands.append( { { "sh", "-c", m_cmdSshdUseradd + " " + m_sshdUsername }, QString() } );
+        commands.append(
+            { { "sh", "-c", m_cmdPasswd + " " + m_sshdUsername }, m_sshdPassword + "\n" + m_sshdPassword + "\n" } );
     }
 
-    foreach( auto command, commands ) {
+    foreach ( auto command, commands )
+    {
         auto location = System::RunLocation::RunInTarget;
         const QString pathRoot = "/";
         const QStringList args = command.first;
         const QString stdInput = command.second;
 
-        ProcessResult res = System::runCommand( location, args, pathRoot,
-                                                stdInput,
-                                                chrono::seconds( 30 ));
-        if ( res.getExitCode() ) {
+        ProcessResult res = System::runCommand( location, args, pathRoot, stdInput, chrono::seconds( 30 ) );
+        if ( res.getExitCode() )
+        {
             return JobResult::error( "Command failed:<br><br>"
-                                     "'" + args.join(" ") + "'<br><br>"
-                                     " with output:<br><br>"
-                                     "'" + res.getOutput() + "'");
+                                     "'"
+                                     + args.join( " " )
+                                     + "'<br><br>"
+                                       " with output:<br><br>"
+                                       "'"
+                                     + res.getOutput() + "'" );
         }
     }
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
index a7a2fbdf2c75..498a52140443 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.h
@@ -8,10 +8,14 @@ class UsersJob : public Calamares::Job
 {
     Q_OBJECT
 public:
-    UsersJob( QString cmdPasswd, QString cmdSshd, QString cmdSshdUseradd,
+    UsersJob( QString cmdPasswd,
+              QString cmdSshd,
+              QString cmdSshdUseradd,
               bool isSshEnabled,
-              QString username, QString password,
-              QString sshdUsername, QString sshdPassword );
+              QString username,
+              QString password,
+              QString sshdUsername,
+              QString sshdPassword );
 
     QString prettyName() const override;
     Calamares::JobResult exec() override;
