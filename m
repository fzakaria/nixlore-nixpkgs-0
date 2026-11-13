From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustdesk-flutter: add updateScript
Date: Fri, 13 Nov 2026 16:02:15 +0000
Message-ID: <587741.patch.d792bb81adc8@nixpkgs.nixlore.dev>
In-Reply-To: <587741@nixpkgs.nixlore.dev>
References: <587741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587741/commits/d792bb81adc80c4c5d1878ef7f301b3134d78c86
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 23a82b833a3d..94d3ef3d7c70 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -20,6 +20,7 @@
   libyuv,
   pam,
   makeDesktopItem,
+  nix-update-script,
   rustPlatform,
   libayatana-appindicator,
   rustc,
@@ -265,6 +266,8 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
     homepage = "https://rustdesk.com";
