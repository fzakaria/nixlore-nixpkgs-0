From: "undef" <gitlab@undef.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] [mobile] bugfix: initialise externalToInternal
Date: Sun, 03 Aug 2025 13:22:11 +0000
Message-ID: <430636.patch.66197970b275@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/66197970b275ec270a710d7a1489fb0a6ddb4122
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable was uninitialised, leading to an undefined action occurring
when the install target screen is skipped.
---
 .../ca/calamares-nixos-extensions/src/modules/mobile/Config.h   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
index cebf3ef5518d..ea304ecfa8c5 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/Config.h
@@ -156,7 +156,7 @@ private:
     QString m_cmdMount;
     QString m_targetDeviceRoot;
     QString m_targetDeviceRootInternal;
-    bool m_installFromExternalToInternal;
+    bool m_installFromExternalToInternal = false;
 
     /* users job */
     QString m_cmdPasswd;
