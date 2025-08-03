From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] [mobile] create Users job in jobs()
Date: Sun, 03 Aug 2025 13:21:52 +0000
Message-ID: <430636.patch.92e687770a4f@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/92e687770a4fe26986b8200d5c20b2c1a9ee5abc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't create the user's job in MobileQmlViewStep::onLeave() anymore.
Instead, have Config::createJobs() and call that from
MobileQmlViewStep::jobs(), as suggested by Adriaan, and that's also how
it's done in the keyboard module in calamares.git. This allows getting
rid of m_jobs, and makes it less awkward to pass parameters to the job.

Related: https://github.com/calamares/calamares-extensions/pull/6#discussion_r545048454
---
 .../src/modules/mobile/Config.cpp             | 23 +++++++++++++++++++
 .../src/modules/mobile/Config.h               |  4 ++++
 .../src/modules/mobile/MobileQmlViewStep.cpp  | 19 ++-------------
 .../src/modules/mobile/MobileQmlViewStep.h    |  1 -
 4 files changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
index 7b1c954bcbcc..13100effe6c6 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.cpp
@@ -1,6 +1,8 @@
 /* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "Config.h"
+#include "UsersJob.h"
+
 #include <QVariant>
 
 Config::Config( QObject* parent )
@@ -53,6 +55,27 @@ Config::setConfigurationMap( const QVariantMap& cfgMap )
     m_cmdSshdUseradd = cfgStr( cfgMap, "cmdSshdUseradd", "useradd -G wheel -m" );
 }
 
+Calamares::JobList
+Config::createJobs()
+{
+    QList< Calamares::job_ptr > list;
+    QString cmdSshd = m_isSshEnabled ? m_cmdSshdEnable : m_cmdSshdDisable;
+
+    /* Put users job in queue (should run after unpackfs) */
+    Calamares::Job* j = new UsersJob( m_featureSshd,
+                                      m_cmdPasswd,
+                                      cmdSshd,
+                                      m_cmdSshdUseradd,
+                                      m_isSshEnabled,
+                                      m_username,
+                                      m_userPassword,
+                                      m_sshdUsername,
+                                      m_sshdPassword );
+    list.append( Calamares::job_ptr( j ) );
+
+    return list;
+}
+
 void
 Config::setUserPassword( const QString& userPassword )
 {
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 095d3a4febbb..1297d60de89d 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -1,6 +1,9 @@
 /* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #pragma once
+
+#include "Job.h"
+
 #include <QObject>
 #include <memory>
 
@@ -42,6 +45,7 @@ class Config : public QObject
 public:
     Config( QObject* parent = nullptr );
     void setConfigurationMap( const QVariantMap& );
+    Calamares::JobList createJobs();
 
     /* welcome */
     QString osName() const { return m_osName; }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
index 49c403d03331..3786599e6a11 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.cpp
@@ -2,7 +2,6 @@
  * SPDX-License-Identifier: GPL-3.0-or-later */
 #include "MobileQmlViewStep.h"
 #include "PartitionJob.h"
-#include "UsersJob.h"
 
 #include "GlobalStorage.h"
 #include "JobQueue.h"
@@ -35,7 +34,7 @@ MobileQmlViewStep::MobileQmlViewStep( QObject* parent )
 void
 MobileQmlViewStep::onLeave()
 {
-    Calamares::Job *partition, *users;
+    Calamares::Job* partition;
 
     /* HACK: run partition job now */
     partition = new PartitionJob( m_config->cmdLuksFormat(),
@@ -50,20 +49,6 @@ MobileQmlViewStep::onLeave()
     {
         cError() << "PARTITION JOB FAILED: " << res.message();
     }
-
-    /* Put users job in queue (should run after unpackfs) */
-    m_jobs.clear();
-    QString cmdSshd = m_config->isSshEnabled() ? m_config->cmdSshdEnable() : m_config->cmdSshdDisable();
-    users = new UsersJob( m_config->featureSshd(),
-                          m_config->cmdPasswd(),
-                          cmdSshd,
-                          m_config->cmdSshdUseradd(),
-                          m_config->isSshEnabled(),
-                          m_config->username(),
-                          m_config->userPassword(),
-                          m_config->sshdUsername(),
-                          m_config->sshdPassword() );
-    m_jobs.append( Calamares::job_ptr( users ) );
 }
 
 bool
@@ -96,7 +81,7 @@ MobileQmlViewStep::isAtEnd() const
 Calamares::JobList
 MobileQmlViewStep::jobs() const
 {
-    return m_jobs;
+    return m_config->createJobs();
 }
 
 QObject*
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
index c889d0ed56d1..a59568047a4d 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/MobileQmlViewStep.h
@@ -32,7 +32,6 @@ public:
 
 private:
     Config* m_config;
-    QList< Calamares::job_ptr > m_jobs;
 };
 
 CALAMARES_PLUGIN_FACTORY_DECLARATION( MobileQmlViewStepFactory )
