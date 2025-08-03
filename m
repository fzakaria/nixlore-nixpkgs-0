From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] [mobile] Config.h: tweak signal related comments
Date: Sun, 03 Aug 2025 13:21:49 +0000
Message-ID: <430636.patch.a1ecd650cf28@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/a1ecd650cf28952a570edd232cdd9ee64bfadc9b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a typo and make the "booleans we don't read from QML don't need
a signal" message generic with one example, but not with a listing of
all these booleans. Then we won't need to adjust this comment with each
new one.
---
 .../calamares-nixos-extensions/src/modules/mobile/Config.h   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index 687a3bc94752..095d3a4febbb 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -119,13 +119,14 @@ private:
     QString m_cmdSshdUseradd;
 
 signals:
+    /* booleans we don't read from QML (like isSshEnabled) don't need a signal */
+
     /* default user */
     void userPasswordChanged( QString userPassword );
 
-    /* ssh server + credetials */
+    /* ssh server + credentials */
     void sshdUsernameChanged( QString sshdUsername );
     void sshdPasswordChanged( QString sshdPassword );
-    /* isSshEnabled doesn't need a signal, we don't read it from QML */
 
     /* full disk encryption */
     void fdePasswordChanged( QString fdePassword );
