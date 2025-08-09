From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kdePackages: Frameworks 6.16 -> 6.17
Date: Sat, 09 Aug 2025 06:53:40 +0000
Message-ID: <432198.patch.309af598bc05@nixpkgs.nixlore.dev>
In-Reply-To: <432198@nixpkgs.nixlore.dev>
References: <432198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432198/commits/309af598bc0584bfd0ebc35ef774bfa3279fedc3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of patches got upstreamed. Yay.
---
 pkgs/kde/frameworks/kpackage/default.nix      |   3 -
 .../frameworks/kpackage/follow-symlinks.patch |  13 -
 pkgs/kde/frameworks/kservice/default.nix      |   4 +-
 .../qdiriterator-follow-symlinks.patch        |  13 -
 pkgs/kde/frameworks/solid/default.nix         |   5 -
 .../frameworks/solid/fix-search-path.patch    |  17 -
 pkgs/kde/generated/sources/frameworks.json    | 432 +++++++++---------
 7 files changed, 217 insertions(+), 270 deletions(-)
 delete mode 100644 pkgs/kde/frameworks/kpackage/follow-symlinks.patch
 delete mode 100644 pkgs/kde/frameworks/kservice/qdiriterator-follow-symlinks.patch
 delete mode 100644 pkgs/kde/frameworks/solid/fix-search-path.patch

diff --git a/pkgs/kde/frameworks/kpackage/default.nix b/pkgs/kde/frameworks/kpackage/default.nix
index f18b43d42d53..e157497a63f5 100644
--- a/pkgs/kde/frameworks/kpackage/default.nix
+++ b/pkgs/kde/frameworks/kpackage/default.nix
@@ -2,8 +2,5 @@
 mkKdeDerivation {
   pname = "kpackage";
 
-  # Follow symlinks when resolving packages
-  # FIXME(later): upstream
-  patches = [ ./follow-symlinks.patch ];
   meta.mainProgram = "kpackagetool6";
 }
diff --git a/pkgs/kde/frameworks/kpackage/follow-symlinks.patch b/pkgs/kde/frameworks/kpackage/follow-symlinks.patch
deleted file mode 100644
index 8f0af89e1666..000000000000
--- a/pkgs/kde/frameworks/kpackage/follow-symlinks.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/kpackage/packageloader.cpp b/src/kpackage/packageloader.cpp
-index 9dbd1f6..c50a6e5 100644
---- a/src/kpackage/packageloader.cpp
-+++ b/src/kpackage/packageloader.cpp
-@@ -128,7 +128,7 @@ QList<KPluginMetaData> PackageLoader::listPackages(const QString &packageFormat,
-     }
-
-     for (auto const &plugindir : std::as_const(paths)) {
--        QDirIterator it(plugindir, QStringList{QStringLiteral("metadata.json")}, QDir::Files, QDirIterator::Subdirectories);
-+        QDirIterator it(plugindir, QStringList{QStringLiteral("metadata.json")}, QDir::Files, QDirIterator::Subdirectories | QDirIterator::FollowSymlinks);
-         std::unordered_set<QString> dirs;
-         while (it.hasNext()) {
-             it.next();
diff --git a/pkgs/kde/frameworks/kservice/default.nix b/pkgs/kde/frameworks/kservice/default.nix
index 5a7bb7a5884a..ed773cee5147 100644
--- a/pkgs/kde/frameworks/kservice/default.nix
+++ b/pkgs/kde/frameworks/kservice/default.nix
@@ -2,10 +2,8 @@
 mkKdeDerivation {
   pname = "kservice";
 
-  # FIXME(later): upstream
+  # FIXME(later): the whole sycoca situation is very bad
   patches = [
-    # follow symlinks when generating sycoca
-    ./qdiriterator-follow-symlinks.patch
     # explode less when sycoca is deleted
     ./handle-sycoca-deletion.patch
   ];
diff --git a/pkgs/kde/frameworks/kservice/qdiriterator-follow-symlinks.patch b/pkgs/kde/frameworks/kservice/qdiriterator-follow-symlinks.patch
deleted file mode 100644
index fdd8b4d81a18..000000000000
--- a/pkgs/kde/frameworks/kservice/qdiriterator-follow-symlinks.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/sycoca/kbuildsycoca.cpp b/src/sycoca/kbuildsycoca.cpp
-index b125299..0682b90 100644
---- a/src/sycoca/kbuildsycoca.cpp
-+++ b/src/sycoca/kbuildsycoca.cpp
-@@ -207,7 +207,7 @@ bool KBuildSycoca::build()
-         const QStringList dirs = QStandardPaths::locateAll(QStandardPaths::GenericDataLocation, m_resourceSubdir, QStandardPaths::LocateDirectory);
-         qCDebug(SYCOCA) << "Looking for subdir" << m_resourceSubdir << "=>" << dirs;
-         for (const QString &dir : dirs) {
--            QDirIterator it(dir, QDirIterator::Subdirectories);
-+            QDirIterator it(dir, QDirIterator::Subdirectories | QDirIterator::FollowSymlinks);
-             while (it.hasNext()) {
-                 const QString filePath = it.next();
-                 Q_ASSERT(filePath.startsWith(dir)); // due to the line below...
diff --git a/pkgs/kde/frameworks/solid/default.nix b/pkgs/kde/frameworks/solid/default.nix
index 6b767e9d43f7..3092f9e03405 100644
--- a/pkgs/kde/frameworks/solid/default.nix
+++ b/pkgs/kde/frameworks/solid/default.nix
@@ -8,11 +8,6 @@
 mkKdeDerivation {
   pname = "solid";
 
-  patches = [
-    # Also search /run/wrappers for mount/umount
-    ./fix-search-path.patch
-  ];
-
   extraNativeBuildInputs = [
     qttools
     bison
diff --git a/pkgs/kde/frameworks/solid/fix-search-path.patch b/pkgs/kde/frameworks/solid/fix-search-path.patch
deleted file mode 100644
index 010aa1f3efcc..000000000000
--- a/pkgs/kde/frameworks/solid/fix-search-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/solid/devices/backends/fstab/fstabhandling.cpp b/src/solid/devices/backends/fstab/fstabhandling.cpp
-index ac2a628..7ee46cc 100644
---- a/src/solid/devices/backends/fstab/fstabhandling.cpp
-+++ b/src/solid/devices/backends/fstab/fstabhandling.cpp
-@@ -275,7 +275,11 @@ bool Solid::Backends::Fstab::FstabHandling::callSystemCommand(const QString &com
-                                                               const QObject *receiver,
-                                                               std::function<void(QProcess *)> callback)
- {
--    static const QStringList searchPaths{QStringLiteral("/sbin"), QStringLiteral("/bin"), QStringLiteral("/usr/sbin"), QStringLiteral("/usr/bin")};
-+    static const QStringList searchPaths{QStringLiteral("/run/wrappers/bin"),
-+                                         QStringLiteral("/sbin"),
-+                                         QStringLiteral("/bin"),
-+                                         QStringLiteral("/usr/sbin"),
-+                                         QStringLiteral("/usr/bin")};
-     static const QString joinedPaths = searchPaths.join(QLatin1Char(':'));
-     const QString exec = QStandardPaths::findExecutable(commandName, searchPaths);
-     if (exec.isEmpty()) {
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index ed65482e3acb..4ebf185b40a5 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/attica-6.16.0.tar.xz",
-    "hash": "sha256-XRyI9k0G942CWEtSdfIGI1aGb4K3/fuXKKxNxNUJvmo="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/attica-6.17.0.tar.xz",
+    "hash": "sha256-L6tKLTLpj2JGW4G9puQW/3+pnWqklMSyYfh3J1j2txo="
   },
   "baloo": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/baloo-6.16.0.tar.xz",
-    "hash": "sha256-jCf+7KJasHOGLkM8c1eC8ocTVo0TkKhHcbG6Q/YXH2U="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/baloo-6.17.0.tar.xz",
+    "hash": "sha256-IarD6V6gld8Cm74L1WY6o5ioiU6cMep/q7XNC5hIVEo="
   },
   "bluez-qt": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/bluez-qt-6.16.0.tar.xz",
-    "hash": "sha256-d/bDDzeou+z3PV849DCDh55CCJY50BeUU0V9O1h9pZQ="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/bluez-qt-6.17.0.tar.xz",
+    "hash": "sha256-c25rDDFYl8XqhEVE/u71L9HplI7E/yTyxSxf1xig5l0="
   },
   "breeze-icons": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/breeze-icons-6.16.0.tar.xz",
-    "hash": "sha256-lG55O2dBJtuYTi94O+SzSOnGjCUn003dcl+csIYpNrQ="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/breeze-icons-6.17.0.tar.xz",
+    "hash": "sha256-T/x1iG6aFKKgLaSHFgC4wLWkB1a46Zy+z7UVaW2Tw7g="
   },
   "extra-cmake-modules": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/extra-cmake-modules-6.16.0.tar.xz",
-    "hash": "sha256-6IHBnjNb64IybgLQAHZufugyTXzoWD3w9b/UwmmY+/4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/extra-cmake-modules-6.17.0.tar.xz",
+    "hash": "sha256-3+yxfQI49N4d00hbkqZgYTfUqcZ7nkzkBAf+DyrsCkA="
   },
   "frameworkintegration": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/frameworkintegration-6.16.0.tar.xz",
-    "hash": "sha256-oOPixXdrGeLeYnOJPwySfvfq3qhqYwHyHhg3fLdZB/w="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/frameworkintegration-6.17.0.tar.xz",
+    "hash": "sha256-nZ4BH6ydmWfZTEPtKiE9hRJjgF4dtdrQjYEv4/DmrRI="
   },
   "kapidox": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kapidox-6.16.0.tar.xz",
-    "hash": "sha256-PNJqLDN0teZgMPhcxjTDeNihMYkkn64QNNZKdw3Fzhs="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kapidox-6.17.0.tar.xz",
+    "hash": "sha256-p6PCwgnPX4EK9IJko2HlJtuskfF5wsAgj6AtxBb58NI="
   },
   "karchive": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/karchive-6.16.0.tar.xz",
-    "hash": "sha256-26GP8r4dC1ehgSoz3mYNTPdiPc+qj5wNZO/eIVJAnP8="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/karchive-6.17.0.tar.xz",
+    "hash": "sha256-YGR8JGRqQ/Z96vN+ICRt+dN5+j91E/6FNqHfozCGW0A="
   },
   "kauth": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kauth-6.16.0.tar.xz",
-    "hash": "sha256-BPPoT9pejOt/EAJm41aaNOgomxBGr07HUFme+tYDSWM="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kauth-6.17.0.tar.xz",
+    "hash": "sha256-pWPMqqYVwfHb30tFrR2ic55A/ZSQvFkGr9WrXa41+TI="
   },
   "kbookmarks": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kbookmarks-6.16.0.tar.xz",
-    "hash": "sha256-ykZWrUmt1SS0tovChgcaWuR/g+xGof2ODDcT1wrWrbU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kbookmarks-6.17.0.tar.xz",
+    "hash": "sha256-BBuWZ9PUhRsOb6Yqn8ESqZOKSHtMpSDu3eG1NWNiF/I="
   },
   "kcalendarcore": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcalendarcore-6.16.0.tar.xz",
-    "hash": "sha256-Uh0dKzVuPXzS4L9oeRnJhlXGJs3p7VIOQvxzDnqVvZs="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcalendarcore-6.17.0.tar.xz",
+    "hash": "sha256-SgZ1xiEcrxg6BnGUskCT3GMBWhpZvge4ZM9F96zRjhM="
   },
   "kcmutils": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcmutils-6.16.0.tar.xz",
-    "hash": "sha256-QD9esyiP+7xky2dBBIAH3egr45DaLFC6FHy0dJIeM0Q="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcmutils-6.17.0.tar.xz",
+    "hash": "sha256-j2XvD09PMlrW4qMMsUJCIg+BGrHgMUFv0/qlRKxoPoo="
   },
   "kcodecs": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcodecs-6.16.0.tar.xz",
-    "hash": "sha256-2NI83IU6qDK/OYhsa2c/7ocnniWM8Bq+sKz+pfcY5ZU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcodecs-6.17.0.tar.xz",
+    "hash": "sha256-B7HG9sMJFWKamTRvn9WoVK/jZykZEfthAAkyd39+mPI="
   },
   "kcolorscheme": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcolorscheme-6.16.0.tar.xz",
-    "hash": "sha256-RgJtCj1SKUM4n6PvZqEp2fx25eYpXIT4F9ErqqJocwM="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcolorscheme-6.17.0.tar.xz",
+    "hash": "sha256-yL1F6ySPw42Bbk6w/ZSdkJwJo6WpCEjvbUBAw1lz97Q="
   },
   "kcompletion": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcompletion-6.16.0.tar.xz",
-    "hash": "sha256-P3HX8kynBFKTIu6tfSEyMx6UYeuRq0idbj2ZDZ18oTM="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcompletion-6.17.0.tar.xz",
+    "hash": "sha256-8i5Mb6zsgSveSrjVagWziiQ92TYsjetPE2fvsbbmRmM="
   },
   "kconfig": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kconfig-6.16.0.tar.xz",
-    "hash": "sha256-umzFjwJf75UlvGQPeWe3wJBTtZLEI2jgltl6lGYaNSU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kconfig-6.17.0.tar.xz",
+    "hash": "sha256-BnQ1skyp989WqM5bEIQ4oVYHsm3FKQWuB9wYfH4pSd4="
   },
   "kconfigwidgets": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kconfigwidgets-6.16.0.tar.xz",
-    "hash": "sha256-YcAlb9rgSbElhr0eDZMegFFdPHAvF4WoiZTuVO7i1cU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kconfigwidgets-6.17.0.tar.xz",
+    "hash": "sha256-C8U2bTjcvhKuoyqoTnfpwnjTxjru1vUJr1KEijCkHiE="
   },
   "kcontacts": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcontacts-6.16.0.tar.xz",
-    "hash": "sha256-/1epqxGblYlTNdQnSBAJz/cq6c9tD8L6mlBPls+sal4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcontacts-6.17.0.tar.xz",
+    "hash": "sha256-GY2yW9x+f+4Rdm7/7ROtRDj2ohG+ihahzR6BXj688ho="
   },
   "kcoreaddons": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcoreaddons-6.16.0.tar.xz",
-    "hash": "sha256-eYonRMKW0Tshbq3X5dgBpv1pVpRKIUerKDDDmZMK4qA="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcoreaddons-6.17.0.tar.xz",
+    "hash": "sha256-AwPW0ennbPnsBqQazRpSCIpA3zooBel+HDJ7r2B4Qqo="
   },
   "kcrash": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kcrash-6.16.0.tar.xz",
-    "hash": "sha256-BuOhCbpZejlRVDMCUElcPgOndLfW8hOjUnia2cNpHcM="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kcrash-6.17.0.tar.xz",
+    "hash": "sha256-UvS93GQuaOlvjxizS7qAO4+fk8uM9eHRqrzP08UoXhM="
   },
   "kdav": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdav-6.16.0.tar.xz",
-    "hash": "sha256-WKHHZkaztSdGp2kOy5hgRIpZ33f8ppGZgxNSdFcGsyU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdav-6.17.0.tar.xz",
+    "hash": "sha256-jYo7A8XFP1iiZgtYm4lzHRgro7xiLHbge/5sv1Cmk8c="
   },
   "kdbusaddons": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdbusaddons-6.16.0.tar.xz",
-    "hash": "sha256-O6G5YoSDo4oTt7zmqsCuLW8Rb2JgGTB4biVNpN/V0UU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdbusaddons-6.17.0.tar.xz",
+    "hash": "sha256-V9ZAv6EcFmC13NPBxx1gWkBULRZX4E2b+Ge3Yb/ncvQ="
   },
   "kdeclarative": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdeclarative-6.16.0.tar.xz",
-    "hash": "sha256-xY33ofUBKG+W0M8LOWWY7eFus8rbyKBdNSNs5N8xyA4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdeclarative-6.17.0.tar.xz",
+    "hash": "sha256-tTY9/HNU0foe1J1xdaAzSo72boK7OJukuv/m93jy4ro="
   },
   "kded": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kded-6.16.0.tar.xz",
-    "hash": "sha256-STcvsB3VPCWyeJYD7WroX+VKcS7X90JsiE0HXTE4Gyo="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kded-6.17.0.tar.xz",
+    "hash": "sha256-T18EudvPOgukKBVBnZabAaZiQCTRSZTVQKlzpjcc8nc="
   },
   "kdesu": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdesu-6.16.0.tar.xz",
-    "hash": "sha256-+cv66IWWz9ALJpdEyJoELfvASCc+NfHH4VhCnbVcjWg="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdesu-6.17.0.tar.xz",
+    "hash": "sha256-ZmiZrVRre9AC4/wWlwMviSDOcmHfLvUZ6B1KrpGXESM="
   },
   "kdnssd": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdnssd-6.16.0.tar.xz",
-    "hash": "sha256-sIvfBcfZjjE2aZWiCHrHRxqJk8SZF9PNecC6HS9pqOA="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdnssd-6.17.0.tar.xz",
+    "hash": "sha256-bhaBoBpM0JZQuk3hu61OwD0/ZFL8B/9PdOJLJAQPPgo="
   },
   "kdoctools": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kdoctools-6.16.0.tar.xz",
-    "hash": "sha256-XAxTGnl4ZQ9ZOmOiq6GmQdWQU350xkSqNhxjWEsRWqI="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kdoctools-6.17.0.tar.xz",
+    "hash": "sha256-J7DssCMieDcQPj+mrePeCqTV9W9PbJeplv5u50vonS8="
   },
   "kfilemetadata": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kfilemetadata-6.16.0.tar.xz",
-    "hash": "sha256-R9aAtiaXQhvf6j3L/rVjUo4+uo2vSFZMPD2lZON2QMU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kfilemetadata-6.17.0.tar.xz",
+    "hash": "sha256-K7mpmEarD3NjbsNPuiRJCKEjWR9/dFi6uRuM+yOSMEQ="
   },
   "kglobalaccel": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kglobalaccel-6.16.0.tar.xz",
-    "hash": "sha256-ZmNGGoJ5i13MufROkcDDfhLJUfh+KVw7p/Rl2se9SqE="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kglobalaccel-6.17.0.tar.xz",
+    "hash": "sha256-/D1AVVQmORRbPkUGgmR0XGEfw+zw0BROqjUyA4+pcfE="
   },
   "kguiaddons": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kguiaddons-6.16.0.tar.xz",
-    "hash": "sha256-nh1TpPvh63zMEGEKFzfZslYHVvib9lCUCnQ1bap9suI="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kguiaddons-6.17.0.tar.xz",
+    "hash": "sha256-XQfbyOJKsQd951t4MKHzYt/zcQ+wQdYbjaAsV3BWq2s="
   },
   "kholidays": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kholidays-6.16.0.tar.xz",
-    "hash": "sha256-VwKcNb0Iw2D4hFOyAuDGe5qr3W+fk/LqBmtqhnjdBQE="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kholidays-6.17.0.tar.xz",
+    "hash": "sha256-W459+Ie/eQ7d1lM5EO76mwCnfyZ1Jg2nHza5XLdk+rI="
   },
   "ki18n": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/ki18n-6.16.0.tar.xz",
-    "hash": "sha256-xSrRCxQ2XmDEohnLZnBtEUR2ZFKXyyqfFUmHR89EIdc="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/ki18n-6.17.0.tar.xz",
+    "hash": "sha256-UPhn2UjBWq2Rw8V/4vZGLNvziB+rb9mbhbFWFvBzmD4="
   },
   "kiconthemes": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kiconthemes-6.16.0.tar.xz",
-    "hash": "sha256-pzopdsxJNhyPoMYS9TyoGvzyx0psTVWsiikW9X0H5AI="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kiconthemes-6.17.0.tar.xz",
+    "hash": "sha256-XPCyBijTAER3cMSrAO2yJezIVWF5KSPsAIP5vJ4LQkc="
   },
   "kidletime": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kidletime-6.16.0.tar.xz",
-    "hash": "sha256-V6ekDXCT16Zpf5pD/1XLyyYp7F0o7OSjeqQADvqmGy0="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kidletime-6.17.0.tar.xz",
+    "hash": "sha256-H2fSZ0nenwn0qw3Esj5T7LhNkhsdUtYSgi/cU8NMOzc="
   },
   "kimageformats": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kimageformats-6.16.0.tar.xz",
-    "hash": "sha256-ht+7BauEX3sZp/7IjhNdFOR68U3BcT2fs5GWZRDB3Es="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kimageformats-6.17.0.tar.xz",
+    "hash": "sha256-GAtnD3ZrrnQDQOWv0gROoIJC6pNUWbuVvIAxPQYgZqg="
   },
   "kio": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kio-6.16.0.tar.xz",
-    "hash": "sha256-Z16/igxyv9/UNO9zUwy3rpISeu/wloiW1nzFqiIzPow="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kio-6.17.0.tar.xz",
+    "hash": "sha256-0A1JUhmPjp/0QzWzQHFGFeASSFftvWfElktQ4MkT1i0="
   },
   "kirigami": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kirigami-6.16.0.tar.xz",
-    "hash": "sha256-FtEUKqzYUU+Vz5vbRLKnIPM5e17mikiaVMhqVgr1VRY="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kirigami-6.17.0.tar.xz",
+    "hash": "sha256-C3+3GaIx/+t/zETIupA+rRO0NYxBnV8LFVUtP8hO11s="
   },
   "kitemmodels": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kitemmodels-6.16.0.tar.xz",
-    "hash": "sha256-cXZuqeePcL1PYbFg9wsx94JcX0x8dNOXFmqdrnsdz1w="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kitemmodels-6.17.0.tar.xz",
+    "hash": "sha256-uQBEF7XpuzMJQ0q5CBmIlZD2v6MtSmU4jQUt9DLAsWY="
   },
   "kitemviews": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kitemviews-6.16.0.tar.xz",
-    "hash": "sha256-xFVB2F7BsG0WC4GcA/BzzwAaYEEfHUVwamEdnquSFN0="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kitemviews-6.17.0.tar.xz",
+    "hash": "sha256-MdHI/2Syju8hbmOkQ6zNxiHFP1HsI+ahN9nghil0L9E="
   },
   "kjobwidgets": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kjobwidgets-6.16.0.tar.xz",
-    "hash": "sha256-UXcD8BiOx911mvONosAyLuKnYxIlGJhTYmr5r/C5Syo="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kjobwidgets-6.17.0.tar.xz",
+    "hash": "sha256-DcVt4ZvON2m3jDTasTmViAFxgPKY3oQZ7aGQmkIRtiQ="
   },
   "knewstuff": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/knewstuff-6.16.0.tar.xz",
-    "hash": "sha256-U+QJqJvXqMHxWOKFG67gPutRZMn6Kp0MD5VtI9bhTmI="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/knewstuff-6.17.0.tar.xz",
+    "hash": "sha256-EFnLfNubqBcN6CoIxoM0kAB6FSpG5L2+JDBO7dwmPWY="
   },
   "knotifications": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/knotifications-6.16.0.tar.xz",
-    "hash": "sha256-Qj2kEFllekljRenXUoqw4N3lP2eBYPL64su8WDypO58="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/knotifications-6.17.0.tar.xz",
+    "hash": "sha256-t4AcVGk15ggqctTH3QOHQHtqGQWriN6b3a82mo7KQUE="
   },
   "knotifyconfig": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/knotifyconfig-6.16.0.tar.xz",
-    "hash": "sha256-kNgo39VsCWU7yVyR5yyQwBnUAhQ3dZ1B5eCay7GDypg="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/knotifyconfig-6.17.0.tar.xz",
+    "hash": "sha256-5aCPeHL/uDb7/pcm64bBBOMK/FWZYTjZZXMfV5SYEmM="
   },
   "kpackage": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kpackage-6.16.0.tar.xz",
-    "hash": "sha256-pF/OECbbO2XN0d0OETdICOJoaRSgYvZkTrqo7TCO48s="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kpackage-6.17.0.tar.xz",
+    "hash": "sha256-eNIxoiM5SSLQKVfheReiCN4OmCJPIfwQ5TislxvbQqQ="
   },
   "kparts": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kparts-6.16.0.tar.xz",
-    "hash": "sha256-3z40gzQPqeuyDlwL9VfOxI3r/Sr53TE70bxFUTHGu2c="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kparts-6.17.0.tar.xz",
+    "hash": "sha256-HmTUJs5HUBqP8brIwjZvDNFT5s1NRA6CfrABXZ44w+k="
   },
   "kpeople": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kpeople-6.16.0.tar.xz",
-    "hash": "sha256-9tT7agWVy7D7CiabFQT59fCkgWYyjIoujeWGFAOV+2o="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kpeople-6.17.0.tar.xz",
+    "hash": "sha256-3Q7EubrtQKL5YM5JA73HkHP1UZaTkzFOOql8dfcw978="
   },
   "kplotting": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kplotting-6.16.0.tar.xz",
-    "hash": "sha256-ohF+0QtcWZL5sWDLmLxTBCzdJX3mubny9bpKalwAvQY="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kplotting-6.17.0.tar.xz",
+    "hash": "sha256-ZlSWW2PQhXwxwhgX5WkxaEwy3d8DXoMWnKbqfWuaJkM="
   },
   "kpty": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kpty-6.16.0.tar.xz",
-    "hash": "sha256-l2Gx9a9/oQ5+PKi1KpoQ4kr5lN565kLBVdunyZsU6c8="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kpty-6.17.0.tar.xz",
+    "hash": "sha256-lqcWh6jeC+zDSoFXVy0kQLqNS5dv1dCBMzHf2GuSqrs="
   },
   "kquickcharts": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kquickcharts-6.16.0.tar.xz",
-    "hash": "sha256-A6cPpbWx8Ji7zAIN0XkrjAuZnYvnzNGzS3n1t6OfGD0="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kquickcharts-6.17.0.tar.xz",
+    "hash": "sha256-HiBqloTYgs4sFH5DY5LcPvbNp55Lwt31qgOY0uLdxaQ="
   },
   "krunner": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/krunner-6.16.0.tar.xz",
-    "hash": "sha256-8xF0ETFVLRSHWIBwfXBAICi/sADQ2W+Ac0ZDEfyrXbw="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/krunner-6.17.0.tar.xz",
+    "hash": "sha256-nUpcDHSwz6njXDHediYz3ewEOcUPpEvIW+woraAQaRI="
   },
   "kservice": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kservice-6.16.0.tar.xz",
-    "hash": "sha256-7l7J6pMVqdHlLT5t4duLuPPZRcQmCoUjy+NIl7HMCB4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kservice-6.17.0.tar.xz",
+    "hash": "sha256-sBRpfqO6NZ9GpunPlQ17vXqc8J6Vs2cYw2tmBalCSu4="
   },
   "kstatusnotifieritem": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kstatusnotifieritem-6.16.0.tar.xz",
-    "hash": "sha256-c8JZCy9vtfYfw7fcAh33Y78POWnB6rjF0Lhd9EWsrSA="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kstatusnotifieritem-6.17.0.tar.xz",
+    "hash": "sha256-Z4qb/IcAZtVBO7z6CaVrgrCv/SvCIs5XAdAqixKe3ZE="
   },
   "ksvg": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/ksvg-6.16.0.tar.xz",
-    "hash": "sha256-7jvwcm6EE3wTHM1cYcF/CO3AwNjp+ifSbNOkUk9c9sM="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/ksvg-6.17.0.tar.xz",
+    "hash": "sha256-Nyjalmky8g8ZClRaf0Lt6i+b2+bXJ6W8G1V+9RVbf5Q="
   },
   "ktexteditor": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/ktexteditor-6.16.0.tar.xz",
-    "hash": "sha256-q+v+ep7kuhq44bG4A16UihdEUczoq0rYJ404mg5ZcSg="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/ktexteditor-6.17.0.tar.xz",
+    "hash": "sha256-mQTAxckzo2jW9JLZ4RbMziAQVNWgKbiw/gdZ/4frjKM="
   },
   "ktexttemplate": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/ktexttemplate-6.16.0.tar.xz",
-    "hash": "sha256-GIDPGokAMdxhclE9Pf54841XJhhJeCIMpxQqOm5A+bU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/ktexttemplate-6.17.0.tar.xz",
+    "hash": "sha256-FddZQdFerDzRJDBmsTow1sFFHKYwsMKbNiS+NK1z6XI="
   },
   "ktextwidgets": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/ktextwidgets-6.16.0.tar.xz",
-    "hash": "sha256-y3GK4SwoobF/LlUvCPEhrqmabdX/Q3snBYGrknCgLqE="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/ktextwidgets-6.17.0.tar.xz",
+    "hash": "sha256-M9RuzdA/9oWC2lzvJRkhqMbnpdt62b/QQyywBxKsKeM="
   },
   "kunitconversion": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kunitconversion-6.16.0.tar.xz",
-    "hash": "sha256-paRy6b9YQZEZXdQH0JvEZ5o0uGmpern9+DqspY6LDg0="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kunitconversion-6.17.0.tar.xz",
+    "hash": "sha256-8mJaS6JbMyn7lzAkkHO800m3o0Y2IUjH+peYnvx+XMo="
   },
   "kuserfeedback": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kuserfeedback-6.16.0.tar.xz",
-    "hash": "sha256-9PdE4KqHikyYSZ7vp5jq7Z3ZzesZIYIpKlTf1+uB5vU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kuserfeedback-6.17.0.tar.xz",
+    "hash": "sha256-DxtTYf+m//Euw9/Xo+SxsqpuutxK/MA6nTHC1JvsfK8="
   },
   "kwallet": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kwallet-6.16.0.tar.xz",
-    "hash": "sha256-2N0zDSxGQ9M1BQwXCSUilBCKdat3zbZytW9AvKaFTu0="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kwallet-6.17.0.tar.xz",
+    "hash": "sha256-RMr2kfR7okby77E/nI9xI8fmdF1CgVYCKLgVjMi5PX0="
   },
   "kwidgetsaddons": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kwidgetsaddons-6.16.0.tar.xz",
-    "hash": "sha256-dmP4gFL9jKlHuf4Lvq0E/yKOiE8SRJijKMww6fFykVw="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kwidgetsaddons-6.17.0.tar.xz",
+    "hash": "sha256-3LMzh5U80EKdQpfWKLSHLno6lwzOXqhLRGZ32LdIfqE="
   },
   "kwindowsystem": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kwindowsystem-6.16.0.tar.xz",
-    "hash": "sha256-3DtaxeXq6lt2r46F8GXdvOkf9+P8wTxtYArVO7U7GzE="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kwindowsystem-6.17.0.tar.xz",
+    "hash": "sha256-JZq+9YsJrRqAIrXLlIMamPPltcx8ZfegtAvmQ2F1b2M="
   },
   "kxmlgui": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/kxmlgui-6.16.0.tar.xz",
-    "hash": "sha256-Jv5TddlQKcWoKNW0f8SyDoaEvDvojfG8lAgoIc4yp04="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/kxmlgui-6.17.0.tar.xz",
+    "hash": "sha256-oYBxacosOGqNPiXLKwZlVOSWY6bj9jLxoZaO9UdkMOM="
   },
   "modemmanager-qt": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/modemmanager-qt-6.16.0.tar.xz",
-    "hash": "sha256-O5kp60TDNZpr6cX/D68oGKJ3E/4kfcJdSX87UfYi+J4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/modemmanager-qt-6.17.0.tar.xz",
+    "hash": "sha256-tB/h3ZoOFGrbTYCY1WnWsRKR9AyQ33DfuqatFlThjXY="
   },
   "networkmanager-qt": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/networkmanager-qt-6.16.0.tar.xz",
-    "hash": "sha256-ue0LqpFZzFqsdlG+SKmAzHy1g5M8QSzvg4WWEoy9ZkU="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/networkmanager-qt-6.17.0.tar.xz",
+    "hash": "sha256-2Dvq6Gf7fWaYhvUTiT+O7Fi116JLQp2J3FxsCLej9OA="
   },
   "prison": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/prison-6.16.0.tar.xz",
-    "hash": "sha256-OCsrnjoAVcNLYCkDUrhWaov/dcqHNblTSgdjg9bk5RA="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/prison-6.17.0.tar.xz",
+    "hash": "sha256-VULdBzPga+rm+M+L8n/5gfNCBf6YEl2RC+LFP/9HAHw="
   },
   "purpose": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/purpose-6.16.0.tar.xz",
-    "hash": "sha256-qg/yyY4M1RfE2BkUuij0phAbJe6ayxd0gJZ/RbA5iL8="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/purpose-6.17.0.tar.xz",
+    "hash": "sha256-aJVl1esJmeHM2S6PhB/IJBqwJInKbDOfSNVBtbqTdko="
   },
   "qqc2-desktop-style": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/qqc2-desktop-style-6.16.0.tar.xz",
-    "hash": "sha256-OrEsPiMsbFvco5c4rG8aUXvv9tpY3jbhAUuDVf9jw+c="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/qqc2-desktop-style-6.17.0.tar.xz",
+    "hash": "sha256-YxvYnVyCp/k+omvCB50d+Bwy518XfTNGqcsQqc10d5c="
   },
   "solid": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/solid-6.16.0.tar.xz",
-    "hash": "sha256-AOxgnXmTNbr7l7an1KXAYatKDrEOQIno4QSUIyG+uKA="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/solid-6.17.0.tar.xz",
+    "hash": "sha256-F/BRDvE0tm5kfuIXtkhwUy11fHIcgV8gxJVnuXnJxyU="
   },
   "sonnet": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/sonnet-6.16.0.tar.xz",
-    "hash": "sha256-F0LNOh3Es7ejhx79lxXv0nEL/7eimg6rFdTBeqzKwrg="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/sonnet-6.17.0.tar.xz",
+    "hash": "sha256-Sv726cpy7bbCKAC0rPtFDfcSHlB3yFITrKX1arn0Fgs="
   },
   "syndication": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/syndication-6.16.0.tar.xz",
-    "hash": "sha256-kB9ScHIJEYGBdAJObNL+RMlMdS822wzhjTp9zZpstt4="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/syndication-6.17.0.tar.xz",
+    "hash": "sha256-1acUsJ72pQtn9V1Y+Mbu+hu6VSUn3tEUWEi1RmMw6pM="
   },
   "syntax-highlighting": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/syntax-highlighting-6.16.0.tar.xz",
-    "hash": "sha256-dKE3GbTz+l26cjUrVnPLbnu2EhveHiiG8dr/J+LyT1o="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/syntax-highlighting-6.17.0.tar.xz",
+    "hash": "sha256-PRa+wPvrhTvmhMNfR1UNWYFNsfS3B+x3uGLzZQ81P8w="
   },
   "threadweaver": {
-    "version": "6.16.0",
-    "url": "mirror://kde/stable/frameworks/6.16/threadweaver-6.16.0.tar.xz",
-    "hash": "sha256-6J0fJ2rvd0MN1X9/LlwZW3IBM06e0RTcJMe6WUMOFLY="
+    "version": "6.17.0",
+    "url": "mirror://kde/stable/frameworks/6.17/threadweaver-6.17.0.tar.xz",
+    "hash": "sha256-dx/4nBwBKj6iuu1YyAPs1+iwuJKOOuvBHAffXM8FT0Q="
   }
 }
\ No newline at end of file
