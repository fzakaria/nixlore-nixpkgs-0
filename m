From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] [mobile] Fix build (and conventions)
Date: Sun, 03 Aug 2025 13:21:34 +0000
Message-ID: <430636.patch.43b2f50a5548@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/43b2f50a5548ffb84a987bec10d3022c893eb27b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/mobile/UsersJob.cpp                         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
index 3149bb444c10..447cacdcc500 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/UsersJob.cpp
@@ -42,14 +42,14 @@ UsersJob::exec()
     using namespace CalamaresUtils;
     using namespace std;
 
-    QList< QPair<const QStringList, const QString> > commands = {
+    QList< QPair<QStringList, QString> > commands = {
         { {"sh", "-c", m_cmdPasswd + " " + m_username}, m_password + "\n" + m_password + "\n" },
-        { {"sh", "-c", m_cmdSshd}, nullptr},
+        { {"sh", "-c", m_cmdSshd}, QString()},
     };
 
     if (m_isSshEnabled) {
         commands.append({{"sh", "-c", m_cmdSshdUseradd + " " + m_sshdUsername},
-                         nullptr});
+                         QString()});
         commands.append({{"sh", "-c", m_cmdPasswd + " " + m_sshdUsername},
                          m_sshdPassword + "\n" + m_sshdPassword + "\n"});
     }
