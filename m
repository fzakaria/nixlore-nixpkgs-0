From: "tiagoflopes" <tiagoflopes@ua.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add tiagoflopes
Date: Fri, 06 Nov 2026 19:56:29 +0000
Message-ID: <584139.patch.af6cb8ad8792@nixpkgs.nixlore.dev>
In-Reply-To: <584139@nixpkgs.nixlore.dev>
References: <584139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584139/commits/af6cb8ad87929ab10dd4675bf68557726591dc98
X-GitHub-Login: tiagoflopes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../misc/learnharness/default.nix             | 19 ---------------
 pkgs/by-name/le/learnharness/package.nix      | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 29 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/applications/misc/learnharness/default.nix
 create mode 100644 pkgs/by-name/le/learnharness/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dc61f3f7fa96..2882c93891db 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29684,6 +29684,12 @@
     github = "thunze";
     githubId = 22795263;
   };
+  tiagoflopes = {
+    name = "Tiago Lopes";
+    github = "tiagoflopes";
+    githubId = 120393752;
+    email = "tiago.jflopes@gmail.com";
+   };
   tiagolobocastro = {
     email = "tiagolobocastro@gmail.com";
     github = "tiagolobocastro";
diff --git a/pkgs/applications/misc/learnharness/default.nix b/pkgs/applications/misc/learnharness/default.nix
deleted file mode 100644
index d72a5c427e17..000000000000
--- a/pkgs/applications/misc/learnharness/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, fetchurl, appimageTools }:
-
-appimageTools.wrapType2 rec {
-  pname = "learnharness";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
-    hash = "sha256-tb2EmK1TyiqOtwgHNK8OxaquwbtqxV8kboUCnMumncM=";
-  };
-
-  meta = with lib; {
-    description = "LearnHarness uses AI agents to plan and teach lessons from your current understanding to your goal.";
-    homepage = "https://github.com/amosblomqvist/learnharness";
-    license = licenses.agpl3Plus;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ "tiagoflopes" ];
-  };
-}
diff --git a/pkgs/by-name/le/learnharness/package.nix b/pkgs/by-name/le/learnharness/package.nix
new file mode 100644
index 000000000000..37f9dc2eb3e6
--- /dev/null
+++ b/pkgs/by-name/le/learnharness/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "learnharness";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
+    hash = "sha256-tb2EmK1TyiqOtwgHNK8OxaquwbtqxV8kboUCnMumncM=";
+  };
+
+  meta = with lib; {
+    description = "LearnHarness uses AI agents to plan and teach lessons from your current understanding to your goal.";
+    homepage = "https://github.com/amosblomqvist/learnharness";
+    license = licenses.agpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ tiagoflopes ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 714fca8a17e0..a37f59f0636f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8431,8 +8431,6 @@ with pkgs;
 
   kubectl-convert = kubectl.convert;
 
-  learnharness = callPackage ../applications/misc/learnharness { };
-
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
