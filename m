From: "Stepan Samutichev" <stepan.samutichev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenetwork-filesharing: fix recognizing smbd service
Date: Wed, 17 Jun 2026 20:15:45 +0000
Message-ID: <532772.patch.24927de97847@nixpkgs.nixlore.dev>
In-Reply-To: <532772@nixpkgs.nixlore.dev>
References: <532772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532772/commits/24927de9784765001d5bb10eb1b77d171cefad18
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds samba-smbd.service to the list of candidate unit names that the plugin uses when searching for available Samba service
---
 .../gear/kdenetwork-filesharing/default.nix   |  2 ++
 .../samba-service.patch                       | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/kde/gear/kdenetwork-filesharing/samba-service.patch

diff --git a/pkgs/kde/gear/kdenetwork-filesharing/default.nix b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
index 0f51019ab274..ee0d8fd4b3d6 100644
--- a/pkgs/kde/gear/kdenetwork-filesharing/default.nix
+++ b/pkgs/kde/gear/kdenetwork-filesharing/default.nix
@@ -17,6 +17,8 @@ mkKdeDerivation {
 
     # Provide a more NixOS specific Samba hint
     ./samba-hint.patch
+    # Add samba-smbd.service to systemd unit candidates
+    ./samba-service.patch
   ];
 
   extraBuildInputs = [
diff --git a/pkgs/kde/gear/kdenetwork-filesharing/samba-service.patch b/pkgs/kde/gear/kdenetwork-filesharing/samba-service.patch
new file mode 100644
index 000000000000..0b555566b888
--- /dev/null
+++ b/pkgs/kde/gear/kdenetwork-filesharing/samba-service.patch
@@ -0,0 +1,26 @@
+diff --git a/samba/filepropertiesplugin/kauth/authhelper.cpp b/samba/filepropertiesplugin/kauth/authhelper.cpp
+index 9192d51..10e4196 100644
+--- a/samba/filepropertiesplugin/kauth/authhelper.cpp
++++ b/samba/filepropertiesplugin/kauth/authhelper.cpp
+@@ -27,7 +27,7 @@ static QString findAvailableService()
+     // The smb service can be named "smbd.service" on some systems, e.g. Debian.
+     // Ensure the correct service name is used.
+     OrgFreedesktopSystemd1ManagerInterface manager(DBUS_SYSTEMD_SERVICE, DBUS_SYSTEMD_PATH, QDBusConnection::systemBus());
+-    auto candidates = {QStringLiteral("smb.service"), QStringLiteral("smbd.service")};
++    auto candidates = {QStringLiteral("smb.service"), QStringLiteral("smbd.service"), QStringLiteral("samba-smbd.service")};
+ 
+     for (const QString &candidate : candidates) {
+         // If this call doesn't return an error, it means the unit file exists, even if it's disabled.
+diff --git a/samba/filepropertiesplugin/servicehelper.cpp b/samba/filepropertiesplugin/servicehelper.cpp
+index d8ea4ea..8d50e67 100644
+--- a/samba/filepropertiesplugin/servicehelper.cpp
++++ b/samba/filepropertiesplugin/servicehelper.cpp
+@@ -33,7 +33,7 @@ QCoro::Task<QString> findAvailableService()
+     // The smb service can be named "smbd.service" on some systems, e.g. Debian.
+     // Ensure the correct service name is used.
+     OrgFreedesktopSystemd1ManagerInterface manager(DBUS_SYSTEMD_SERVICE, DBUS_SYSTEMD_PATH, QDBusConnection::systemBus());
+-    auto candidates = {QStringLiteral("smb.service"), QStringLiteral("smbd.service")};
++    auto candidates = {QStringLiteral("smb.service"), QStringLiteral("smbd.service"), QStringLiteral("samba-smbd.service")};
+ 
+     for (const QString &candidate : candidates) {
+         // If this call doesn't return an error, it means the unit file exists, even if it's disabled.
