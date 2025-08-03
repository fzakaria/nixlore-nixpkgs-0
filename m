From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] [mobile] Conventionally, create null QString with default constructor
Date: Sun, 03 Aug 2025 13:21:32 +0000
Message-ID: <430636.patch.5346fd7281a4@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/5346fd7281a48e49f113470508247c77214f5508
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/PartitionJob.cpp                | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
index c0eca1023ab9..618e5eda911b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/PartitionJob.cpp
@@ -76,20 +76,20 @@ PartitionJob::exec()
     QString dev = m_targetDeviceRoot;
 
     QList< QPair<const QStringList, const QString> > commands = {
-        {{"mkdir", "-p", pathMount}, nullptr},
+        {{"mkdir", "-p", pathMount}, QString()},
     };
 
     if ( m_isFdeEnabled ) {
         commands.append({
             {{"sh", "-c", m_cmdLuksFormat + " " + dev}, passwordStdin},
             {{"sh", "-c", m_cmdLuksOpen + " " + dev + " " + cryptName}, passwordStdin},
-            {{"sh", "-c", m_cmdMkfsRoot + " " + cryptDev}, nullptr},
-            {{"sh", "-c", m_cmdMount + " " + cryptDev + " " + pathMount}, nullptr},
+            {{"sh", "-c", m_cmdMkfsRoot + " " + cryptDev}, QString()},
+            {{"sh", "-c", m_cmdMount + " " + cryptDev + " " + pathMount}, QString()},
         });
     } else {
         commands.append({
-            {{"sh", "-c", m_cmdMkfsRoot + " " + dev}, nullptr},
-            {{"sh", "-c", m_cmdMount + " " + dev + " " + pathMount}, nullptr}
+            {{"sh", "-c", m_cmdMkfsRoot + " " + dev}, QString()},
+            {{"sh", "-c", m_cmdMount + " " + dev + " " + pathMount}, QString()}
         });
     }
 
