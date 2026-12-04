From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] virtualbox: fixup build by adding `#include` lines
Date: Fri, 04 Dec 2026 11:45:28 +0000
Message-ID: <597473.patch.c2557bd3e507@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/c2557bd3e50795b958598bb515a4d392b4599378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114528.ncr-D3mi1_5c9z0jMwfuiMiQWDIK1TMtmfk8iykMXxw@z>

It got broken after some qt updates, probably.
https://hydra.nixos.org/build/355683107/step/2/log/tail

Yes, I know this diff is ugly.  Feel free to improve.

(cherry picked from commit e6ae977e95e3f833414291bb919d30e5346ec354)
---
 pkgs/by-name/vi/virtualbox/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 589fa4f379a2..5b7bd3f6cecd 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -268,6 +268,13 @@ stdenv_32bit.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i -e 's|/sbin/ifconfig|${net-tools}/bin/ifconfig|' \
       src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
+  ''
+  # TODO: hopefully they fix this in some newer release than 7.2.22
+  + optionalString (!headless) ''
+    sed '1i#include <QFile>' -i \
+      src/VBox/Frontends/VirtualBox/src/{VBoxAboutDlg,helpbrowser/UIHelpBrowserWidget,wizards/importappliance/UIWizardImportAppPageSource}.cpp
+    sed '1i#include <QFileInfo>' -i \
+      src/VBox/Frontends/VirtualBox/src/{helpbrowser/UIHelpViewer,settings/editors/UIStorageSettingsEditor,wizards/exportappliance/{UIWizardExportAppPageVMs,UIWizardExportAppPageExpert},runtime/UIBootFailureDialog}.cpp
   '';
 
   # first line: ugly hack, and it isn't yet clear why it's a problem
