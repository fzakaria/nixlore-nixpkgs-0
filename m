From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {yaziPlugins,yaziFlavors}.{kanagawa,nord}: move to flavors
Date: Sat, 06 Jun 2026 16:30:11 +0000
Message-ID: <528862.patch.f6d9553bcc38@nixpkgs.nixlore.dev>
In-Reply-To: <528862@nixpkgs.nixlore.dev>
References: <528862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528862/commits/f6d9553bcc38415d49e08069eec58800a9c1e5f7
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/flavors/kanagawa/default.nix      | 23 +++++++++++++++++++
 pkgs/by-name/ya/yazi/flavors/nord/default.nix | 23 +++++++++++++++++++
 pkgs/by-name/ya/yazi/plugins/default.nix      |  5 ++++
 .../ya/yazi/plugins/kanagawa/default.nix      | 23 -------------------
 pkgs/by-name/ya/yazi/plugins/nord/default.nix | 23 -------------------
 5 files changed, 51 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ya/yazi/flavors/kanagawa/default.nix
 create mode 100644 pkgs/by-name/ya/yazi/flavors/nord/default.nix
 delete mode 100644 pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
 delete mode 100644 pkgs/by-name/ya/yazi/plugins/nord/default.nix

diff --git a/pkgs/by-name/ya/yazi/flavors/kanagawa/default.nix b/pkgs/by-name/ya/yazi/flavors/kanagawa/default.nix
new file mode 100644
index 000000000000..a592305ae634
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/flavors/kanagawa/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziFlavor,
+}:
+mkYaziFlavor {
+  pname = "kanagawa.yazi";
+  version = "0-unstable-2026-01-02";
+
+  src = fetchFromGitHub {
+    owner = "dangooddd";
+    repo = "kanagawa.yazi";
+    rev = "04985d12842b06bdb3ad5f1b3d7abc631059b7f5";
+    hash = "sha256-Yz0zRVzmgbrk0m7OkItxIK6W0WkPze/t09pWFgziNrw=";
+  };
+
+  meta = {
+    description = "Kanagawa theme for Yazi";
+    homepage = "https://github.com/dangooddd/kanagawa.yazi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.es-sai-fi ];
+  };
+}
diff --git a/pkgs/by-name/ya/yazi/flavors/nord/default.nix b/pkgs/by-name/ya/yazi/flavors/nord/default.nix
new file mode 100644
index 000000000000..bc76f7536ae7
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/flavors/nord/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziFlavor,
+}:
+mkYaziFlavor {
+  pname = "nord.yazi";
+  version = "0-unstable-2026-02-03";
+
+  src = fetchFromGitHub {
+    owner = "stepbrobd";
+    repo = "nord.yazi";
+    rev = "891f0b3048c21ce48cd73948971ebde7a73b7260";
+    hash = "sha256-EcHFLYNfK4pOMxZ0anWSDUPmTQoYdAohnVAtn0XSoO8=";
+  };
+
+  meta = {
+    description = "Nordic yazi";
+    homepage = "https://github.com/stepbrobd/nord.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+  };
+}
diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
index e028c313b148..f2259ec3b996 100644
--- a/pkgs/by-name/ya/yazi/plugins/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   callPackage,
   stdenvNoCC,
@@ -81,3 +82,7 @@ lib.pipe root [
 // {
   inherit mkYaziPlugin;
 }
+// lib.optionalAttrs config.allowAliases {
+  kanagawa = throw "'yaziPlugins.kanagawa' has been moved to 'yaziFlavors.kanagawa'"; # Added 2026-06-07
+  nord = throw "'yaziPlugins.nord' has been moved to 'yaziFlavors.nord'"; # Added 2026-06-07
+}
diff --git a/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix b/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
deleted file mode 100644
index 4fc25212cfc2..000000000000
--- a/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkYaziPlugin,
-}:
-mkYaziPlugin {
-  pname = "kanagawa.yazi";
-  version = "0-unstable-2026-01-02";
-
-  src = fetchFromGitHub {
-    owner = "dangooddd";
-    repo = "kanagawa.yazi";
-    rev = "04985d12842b06bdb3ad5f1b3d7abc631059b7f5";
-    hash = "sha256-Yz0zRVzmgbrk0m7OkItxIK6W0WkPze/t09pWFgziNrw=";
-  };
-
-  meta = {
-    description = "Kanagawa theme for Yazi";
-    homepage = "https://github.com/dangooddd/kanagawa.yazi";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.es-sai-fi ];
-  };
-}
diff --git a/pkgs/by-name/ya/yazi/plugins/nord/default.nix b/pkgs/by-name/ya/yazi/plugins/nord/default.nix
deleted file mode 100644
index df5c757e3934..000000000000
--- a/pkgs/by-name/ya/yazi/plugins/nord/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkYaziPlugin,
-}:
-mkYaziPlugin {
-  pname = "nord.yazi";
-  version = "0-unstable-2026-02-03";
-
-  src = fetchFromGitHub {
-    owner = "stepbrobd";
-    repo = "nord.yazi";
-    rev = "891f0b3048c21ce48cd73948971ebde7a73b7260";
-    hash = "sha256-EcHFLYNfK4pOMxZ0anWSDUPmTQoYdAohnVAtn0XSoO8=";
-  };
-
-  meta = {
-    description = "Nordic yazi";
-    homepage = "https://github.com/stepbrobd/nord.yazi";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ stepbrobd ];
-  };
-}
