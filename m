From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mk-kde-derivation: make use of `lib.licensesSpdx` instead of a custom map
Date: Fri, 21 Aug 2026 10:10:57 +0000
Message-ID: <555007.patch.2a04ab204840@nixpkgs.nixlore.dev>
In-Reply-To: <555007@nixpkgs.nixlore.dev>
References: <555007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555007/commits/2a04ab204840c165ca74a8de5e6a80d83a6924da
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 63 ++++++++++++++----------------
 1 file changed, 29 insertions(+), 34 deletions(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 6635b6cf9dc0..389d8d46031b 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -15,40 +15,35 @@ let
   projectInfo = lib.importJSON ../generated/projects.json;
 
   licenseInfo = lib.importJSON ../generated/licenses.json;
-  licensesBySpdxId =
-    (lib.mapAttrs' (_: v: {
-      name = v.spdxId or "unknown";
-      value = v;
-    }) lib.licenses)
-    // {
-      # https://community.kde.org/Policies/Licensing_Policy
-      "LicenseRef-KDE-Accepted-GPL" = lib.licenses.gpl3Plus;
-      "LicenseRef-KFQF-Accepted-GPL" = lib.licenses.gpl3Plus;
-      "LicenseRef-KDE-Accepted-LGPL" = lib.licenses.lgpl3Plus;
-
-      # https://sjfonts.sourceforge.net/
-      "LicenseRef-SJFonts" = lib.licenses.gpl2Plus;
-
-      # https://invent.kde.org/education/kiten/-/blob/master/LICENSES/LicenseRef-EDRDG.txt
-      "LicenseRef-EDRDG" = lib.licenses.cc-by-sa-30;
-
-      # https://invent.kde.org/kdevelop/kdevelop/-/blob/master/LICENSES/LicenseRef-MIT-KDevelop-Ideal.txt
-      "LicenseRef-MIT-KDevelop-Ideal" = lib.licenses.mit;
-
-      # FIXME: typo lol
-      "ICS" = lib.licenses.isc;
-      "BSD-3-Clauses" = lib.licenses.bsd3;
-
-      # These are only relevant to Qt commercial users
-      "Qt-Commercial-exception-1.0" = null;
-      "LicenseRef-Qt-Commercial" = null;
-      "LicenseRef-Qt-Commercial-exception-1.0" = null;
-
-      # FIXME: ???
-      "LicenseRef-Qt-LGPL-exception-1.0" = null;
-      "LicenseRef-Qt-exception" = null;
-      None = null;
-    };
+  licensesBySpdxId = lib.licensesSpdx // {
+    # https://community.kde.org/Policies/Licensing_Policy
+    "LicenseRef-KDE-Accepted-GPL" = lib.licenses.gpl3Plus;
+    "LicenseRef-KFQF-Accepted-GPL" = lib.licenses.gpl3Plus;
+    "LicenseRef-KDE-Accepted-LGPL" = lib.licenses.lgpl3Plus;
+
+    # https://sjfonts.sourceforge.net/
+    "LicenseRef-SJFonts" = lib.licenses.gpl2Plus;
+
+    # https://invent.kde.org/education/kiten/-/blob/master/LICENSES/LicenseRef-EDRDG.txt
+    "LicenseRef-EDRDG" = lib.licenses.cc-by-sa-30;
+
+    # https://invent.kde.org/kdevelop/kdevelop/-/blob/master/LICENSES/LicenseRef-MIT-KDevelop-Ideal.txt
+    "LicenseRef-MIT-KDevelop-Ideal" = lib.licenses.mit;
+
+    # FIXME: typo lol
+    "ICS" = lib.licenses.isc;
+    "BSD-3-Clauses" = lib.licenses.bsd3;
+
+    # These are only relevant to Qt commercial users
+    "Qt-Commercial-exception-1.0" = null;
+    "LicenseRef-Qt-Commercial" = null;
+    "LicenseRef-Qt-Commercial-exception-1.0" = null;
+
+    # FIXME: ???
+    "LicenseRef-Qt-LGPL-exception-1.0" = null;
+    "LicenseRef-Qt-exception" = null;
+    None = null;
+  };
 
   moveOutputsHook = makeSetupHook {
     name = "kf6-move-outputs-hook";
