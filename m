From: "undef" <gitlab@undef.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] [mobile] Allow user to configure filesystem type
Date: Sun, 03 Aug 2025 13:22:10 +0000
Message-ID: <430636.patch.b2088dcd51e3@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b2088dcd51e3e0926daf83e3e1467ce8bc4a6c56
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user can now configure the target root filesystem type. Options
provided are ext4 (default), f2fs and btrfs.

OS Maintainers are required to provide their own BTRFS install script
which configures default submodules as required.

Allow disabling selection of fstype
This setting is disabled by default and defaults to ext4. Enabling it
will provide the user with a choice of ext4, f2fs and btrfs for the root
filesystem.

Add FS specific mkfs configuration options
This allows distribution maintainers to set the command/script used for
configuring the root filesystem on a per-fs level. Two examples of its
use are:
* F2FS: mkfs.f2fs uses -l for label, rather than -L like other filesystems.
* BTRFS: Distributions can provide a script which will configure submodules
         as requiref for snapshots to work correctly.

Use of QStringList rather than a Model:
We don't need the complexities of a full model here for a list of strings
and labelModel was the wrong one anyway. At least going down that path means
the back and forward buttons work.
---
 .../ca/calamares-nixos-extensions/src/CHANGES |  6 +-
 .../src/modules/mobile/Config.cpp             | 54 ++++++++++++++++-
 .../src/modules/mobile/Config.h               | 37 +++++++++++-
 .../src/modules/mobile/PartitionJob.cpp       |  2 +-
 .../src/modules/mobile/PartitionJob.h         |  2 +-
 .../src/modules/mobile/fs_selection.qml       | 59 +++++++++++++++++++
 .../src/modules/mobile/mobile.conf            | 19 +++++-
 .../src/modules/mobile/mobile.qml             |  3 +
 .../src/modules/mobile/mobile.qrc             |  1 +
 9 files changed, 173 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fs_selection.qml

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
index a6725eab3055..da396b68d6a9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
@@ -10,7 +10,11 @@ have a historical changelog -- this log starts with version 1.0.0.
 # 1.x.x (unreleased) #
 
 This release contains contributions from (alphabetically by first name):
- - No external contributors yet
+ - Undef
+
+Changes and new modules in this release:
+ - *mobile* add ability to select target filesystem.
+ - *mobile* rename cmdMkfsRoot to cmdMkfsRootExt4
 
 
 # 1.1.0 (2021-01-04) #
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index f1c6344c7be4..35d6d59905e8 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -27,14 +27,22 @@ Config::setConfigurationMap( const QVariantMap& cfgMap )
     m_username = getString( cfgMap, "username", "user" );
 
     m_featureSshd = getBool( cfgMap, "featureSshd", true );
+    m_featureFsType = getBool( cfgMap, "featureFsType", false );
 
     m_cmdLuksFormat = getString( cfgMap, "cmdLuksFormat", "cryptsetup luksFormat --use-random" );
     m_cmdLuksOpen = getString( cfgMap, "cmdLuksOpen", "cryptsetup luksOpen" );
-    m_cmdMkfsRoot = getString( cfgMap, "cmdMkfsRoot", "mkfs.ext4 -L 'unknownOS_root'" );
     m_cmdMount = getString( cfgMap, "cmdMount", "mount" );
     m_targetDeviceRoot = getString( cfgMap, "targetDeviceRoot", "/dev/unknown" );
     m_targetDeviceRootInternal = getString( cfgMap, "targetDeviceRootInternal", "" );
 
+    m_cmdMkfsRootBtrfs = getString( cfgMap, "cmdMkfsRootBtrfs", "mkfs.btrfs -L 'unknownOS_root'" );
+    m_cmdMkfsRootExt4 = getString( cfgMap, "cmdMkfsRootExt4", "mkfs.ext4 -L 'unknownOS_root'" );
+    m_cmdMkfsRootF2fs = getString( cfgMap, "cmdMkfsRootF2fs", "mkfs.f2fs -l 'unknownOS_root'" );
+    m_fsList = getStringList( cfgMap, "fsModel", QStringList { "ext4", "f2fs", "btrfs" } );
+    m_defaultFs = getString( cfgMap, "defaultFs", "ext4" );
+    m_fsIndex = m_fsList.indexOf( m_defaultFs );
+    m_fsType = m_defaultFs;
+
     m_cmdInternalStoragePrepare = getString( cfgMap, "cmdInternalStoragePrepare", "ondev-internal-storage-prepare" );
     m_cmdPasswd = getString( cfgMap, "cmdPasswd", "passwd" );
     m_cmdSshdEnable = getString( cfgMap, "cmdSshdEnable", "systemctl enable sshd.service" );
@@ -66,6 +74,24 @@ Config::createJobs()
 void
 Config::runPartitionJobThenLeave( bool b )
 {
+    Calamares::ViewManager* v = Calamares::ViewManager::instance();
+    QString cmdMkfsRoot;
+    if ( m_fsType == QStringLiteral( "btrfs" ) )
+    {
+        cmdMkfsRoot = m_cmdMkfsRootBtrfs;
+    }
+    else if ( m_fsType == QStringLiteral( "f2fs" ) )
+    {
+        cmdMkfsRoot = m_cmdMkfsRootF2fs;
+    }
+    else if ( m_fsType == QStringLiteral( "ext4" ) )
+    {
+        cmdMkfsRoot = m_cmdMkfsRootExt4;
+    }
+    else
+    {
+        v->onInstallationFailed( "Unknown filesystem: '" + m_fsType + "'", "");
+    }
     /* HACK: run partition job
      * The "mobile" module has two jobs, the partition job and the users job.
      * If we added both of them in Config::createJobs(), Calamares would run
@@ -78,7 +104,7 @@ Config::runPartitionJobThenLeave( bool b )
     Calamares::Job* j = new PartitionJob( m_cmdInternalStoragePrepare,
                                           m_cmdLuksFormat,
                                           m_cmdLuksOpen,
-                                          m_cmdMkfsRoot,
+                                          cmdMkfsRoot,
                                           m_cmdMount,
                                           m_targetDeviceRoot,
                                           m_targetDeviceRootInternal,
@@ -87,7 +113,6 @@ Config::runPartitionJobThenLeave( bool b )
                                           m_fdePassword );
     Calamares::JobResult res = j->exec();
 
-    Calamares::ViewManager* v = Calamares::ViewManager::instance();
     if ( res )
     {
         v->next();
@@ -143,3 +168,26 @@ Config::setInstallFromExternalToInternal( const bool val )
 {
     m_installFromExternalToInternal = val;
 }
+
+void
+Config::setFsType( int idx )
+{
+    if ( idx >= 0 && idx < m_fsList.length() ) {
+        setFsType( m_fsList[ idx ] );
+    }
+}
+void
+Config::setFsType( const QString& fsType )
+{
+    if ( fsType != m_fsType ) {
+        m_fsType = fsType;
+        emit fsTypeChanged( m_fsType );
+    }
+}
+
+void
+Config::setFsIndex( const int fsIndex )
+{
+    m_fsIndex = fsIndex;
+    emit fsIndexChanged( m_fsIndex );
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 4ce06bc3f56a..cebf3ef5518d 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -31,12 +31,18 @@ class Config : public QObject
     Q_PROPERTY( QString fdePassword READ fdePassword WRITE setFdePassword NOTIFY fdePasswordChanged )
     Q_PROPERTY( bool isFdeEnabled READ isFdeEnabled WRITE setIsFdeEnabled )
 
+    /* filesystem selection */
+    Q_PROPERTY( QString fsType READ fsType WRITE setFsType NOTIFY fsTypeChanged )
+    Q_PROPERTY( bool featureFsType READ featureFsType CONSTANT FINAL )
+    Q_PROPERTY( QStringList fsList READ fsList CONSTANT FINAL )
+    Q_PROPERTY( QString defaultFs READ defaultFs CONSTANT FINAL )
+    Q_PROPERTY( int fsIndex READ fsIndex WRITE setFsIndex NOTIFY fsIndexChanged )
+
     /* partition job */
     Q_PROPERTY( bool runPartitionJobThenLeave READ runPartitionJobThenLeaveDummy WRITE runPartitionJobThenLeave )
     Q_PROPERTY( QString cmdInternalStoragePrepare READ cmdInternalStoragePrepare CONSTANT FINAL )
     Q_PROPERTY( QString cmdLuksFormat READ cmdLuksFormat CONSTANT FINAL )
     Q_PROPERTY( QString cmdLuksOpen READ cmdLuksOpen CONSTANT FINAL )
-    Q_PROPERTY( QString cmdMkfsRoot READ cmdMkfsRoot CONSTANT FINAL )
     Q_PROPERTY( QString cmdMount READ cmdMount CONSTANT FINAL )
     Q_PROPERTY( QString targetDeviceRoot READ targetDeviceRoot CONSTANT FINAL )
     Q_PROPERTY( QString targetDeviceRootInternal READ targetDeviceRootInternal CONSTANT FINAL )
@@ -79,13 +85,25 @@ public:
     void setFdePassword( const QString& fdePassword );
     void setIsFdeEnabled( bool isFdeEnabled );
 
+    /* filesystem selection */
+    bool featureFsType() { return m_featureFsType; };
+    QString fsType() const { return m_fsType; };
+    void setFsType( int idx );
+    void setFsType( const QString& fsType );
+    QStringList fsList() const { return m_fsList; };
+    int fsIndex() const { return m_fsIndex; };
+    void setFsIndex( const int fsIndex );
+    QString defaultFs() const { return m_defaultFs; };
+
     /* partition job */
     bool runPartitionJobThenLeaveDummy() { return 0; }
     void runPartitionJobThenLeave( bool b );
     QString cmdInternalStoragePrepare() const { return m_cmdInternalStoragePrepare; }
     QString cmdLuksFormat() const { return m_cmdLuksFormat; }
     QString cmdLuksOpen() const { return m_cmdLuksOpen; }
-    QString cmdMkfsRoot() const { return m_cmdMkfsRoot; }
+    QString cmdMkfsRootBtrfs() const { return m_cmdMkfsRootBtrfs; }
+    QString cmdMkfsRootExt4() const { return m_cmdMkfsRootExt4; }
+    QString cmdMkfsRootF2fs() const { return m_cmdMkfsRootF2fs; }
     QString cmdMount() const { return m_cmdMount; }
     QString targetDeviceRoot() const { return m_targetDeviceRoot; }
     QString targetDeviceRootInternal() const { return m_targetDeviceRootInternal; }
@@ -120,11 +138,21 @@ private:
     QString m_fdePassword = "";
     bool m_isFdeEnabled = false;
 
+    /* filesystem selection */
+    bool m_featureFsType;
+    QString m_defaultFs;
+    QString m_fsType;
+    // Index of the currently selected filesystem in UI.
+    int m_fsIndex;
+    QStringList m_fsList;
+
     /* partition job */
     QString m_cmdInternalStoragePrepare;
     QString m_cmdLuksFormat;
     QString m_cmdLuksOpen;
-    QString m_cmdMkfsRoot;
+    QString m_cmdMkfsRootBtrfs;
+    QString m_cmdMkfsRootExt4;
+    QString m_cmdMkfsRootF2fs;
     QString m_cmdMount;
     QString m_targetDeviceRoot;
     QString m_targetDeviceRootInternal;
@@ -148,4 +176,7 @@ signals:
 
     /* full disk encryption */
     void fdePasswordChanged( QString fdePassword );
+
+    void fsTypeChanged( QString fsType );
+    void fsIndexChanged( int fsIndex );
 };
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index 38ca1ae53f6f..1ebdfcf5f606 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -21,7 +21,7 @@ PartitionJob::PartitionJob( const QString& cmdInternalStoragePrepare,
                             const QString& targetDeviceRootInternal,
                             bool installFromExternalToInternal,
                             bool isFdeEnabled,
-                            const QString& password )
+                            const QString& password)
     : Calamares::Job()
     , m_cmdInternalStoragePrepare( cmdInternalStoragePrepare )
     , m_cmdLuksFormat( cmdLuksFormat )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
index e265abd3b0c0..90eb4d395da9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.h
@@ -17,7 +17,7 @@ public:
                   const QString& targetDeviceRootInternal,
                   bool installFromExternalToInternal,
                   bool isFdeEnabled,
-                  const QString& password );
+                  const QString& password);
 
     QString prettyName() const override;
     Calamares::JobResult exec() override;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fs_selection.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fs_selection.qml
new file mode 100644
index 000000000000..078b9e40e442
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fs_selection.qml
@@ -0,0 +1,59 @@
+/* SPDX-FileCopyrightText: 2020 Undef <calamares@undef.tools>
+ * SPDX-License-Identifier: GPL-3.0-or-later */
+import io.calamares.core 1.0
+import io.calamares.ui 1.0
+
+import QtQuick 2.10
+import QtQuick.Controls 2.10
+import QtQuick.Layouts 1.3
+import org.kde.kirigami 2.7 as Kirigami
+import QtGraphicalEffects 1.0
+import QtQuick.Window 2.3
+import QtQuick.VirtualKeyboard 2.1
+
+Item {
+    anchors.left: parent.left
+    anchors.top: parent.top
+    anchors.right: parent.right
+    width: parent.width
+    height: parent.height
+
+    Text {
+        id: mainText
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.top: parent.top
+        anchors.topMargin: 30
+        wrapMode: Text.WordWrap
+
+        text: "Select the filesystem for root partition. If unsure, leave the default."
+
+        width: 500
+    }
+
+    ComboBox {
+        id: fsTypeCB
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.top: mainText.bottom
+        anchors.topMargin: 40
+        width: 500
+        height: 60
+        editable: false
+        model: config.fsList
+        /* Save the current state on selection so it is there when the back button is pressed */
+        onActivated: config.fsType = fsTypeCB.currentText;
+        Component.onCompleted: fsTypeCB.currentIndex = find( config.fsType, Qt.MatchContains );
+    }
+
+    Button {
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.top: fsTypeCB.bottom
+        anchors.topMargin: 40
+        width: 500
+
+        text: qsTr("Continue")
+        onClicked: {
+            config.fsType = fsTypeCB.currentText;
+            navNextFeature();
+        }
+    }
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
index 84ae5d2047d8..dbae56c09260 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
@@ -53,6 +53,17 @@
 ## authentication after installation.
 # featureSshd: true
 
+## Ask the user, which filesystem to use.
+# featureFsType: false
+## Filesystems that the user can choose from.
+#fsModel:
+#        - ext4
+#        - f2fs
+#        - btrfs
+## Default filesystem to display in the dialog. If featureFsType is disabled,
+## this gets used without asking the user.
+# defaultFs: ext4
+
 #######
 ### Commands running in the installer OS
 #######
@@ -69,7 +80,13 @@
 
 ## Format the rootfs with a file system
 ## Arguments: <device>
-# cmdMkfsRoot: "mkfs.ext4 -L 'unknownOS_root'"
+## Btrfs: to allow snapshots to work on the root subvolume, it is recommended that this
+## command be a script which will create a subvolume and make it default
+## An example can be found at:
+## https://gitlab.com/mobian1/calamares-settings-mobian/-/merge_requests/2/diffs#diff-content-dde34f5f1c89e3dea63608c553bbc452dedf428f
+# cmdMkfsRootBtrfs: "mkfs.btrfs -L 'unknownOS_root'"
+# cmdMkfsRootExt4: "mkfs.ext4 -L 'unknownOS_root'"
+# cmdMkfsRootF2fs: "mkfs.f2fs -l 'unknownOS_root'"
 
 ## Mount the partition after formatting with file system
 ## Arguments: <device> <mountpoint>
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index 672848202cd7..8411a393f813 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -22,6 +22,7 @@ Page
         "default_pin": "Lockscreen PIN",
         "ssh_confirm": "SSH server",
         "ssh_credentials": "SSH credentials",
+        "fs_selection": "Root filesystem",
         "fde_confirm": "Full disk encryption",
         "fde_pass": "Full disk encryption",
         "install_confirm": "Ready to install",
@@ -36,6 +37,8 @@ Page
          "screens": ["default_pin"]},
         {"name": "sshd",
          "screens": ["ssh_confirm", "ssh_credentials"]},
+        {"name": "fsType",
+         "screens": ["fs_selection"]},
         {"name": "fde",
          "screens": ["fde_confirm", "fde_pass"]},
         {"name": "installConfirm",
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
index d7521b97690f..a35eed6b6a4e 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
@@ -10,6 +10,7 @@
   <file>default_pin.qml</file> <!-- default user: pin -->
   <file>ssh_confirm.qml</file> <!-- sshd: enable or not? -->
   <file>ssh_credentials.qml</file> <!-- sshd user: username, password -->
+  <file>fs_selection.qml</file> <!-- filesystem selection -->
 
   <file>fde_confirm.qml</file> <!-- enable FDE or not? -->
   <file>fde_pass.qml</file> <!-- FDE password (optional) -->
