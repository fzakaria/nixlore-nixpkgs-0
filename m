From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kubeval: migrate to by-name
Date: Mon, 25 May 2026 14:46:27 +0000
Message-ID: <524046.patch.78477a84d3e4@nixpkgs.nixlore.dev>
In-Reply-To: <524046@nixpkgs.nixlore.dev>
References: <524046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524046/commits/78477a84d3e4503cbd74f7d67f055612df2b65cd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubeval/default.nix    | 42 -------------------
 pkgs/by-name/ku/kubeval/package.nix           | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubeval/default.nix
 create mode 100644 pkgs/by-name/ku/kubeval/package.nix

diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
deleted file mode 100644
index a27d056d10a9..000000000000
--- a/pkgs/applications/networking/cluster/kubeval/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  fetchpatch,
-}:
-
-buildGoModule rec {
-  pname = "kubeval";
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "instrumenta";
-    repo = "kubeval";
-    rev = "v${version}";
-    sha256 = "sha256-pwJOV7V78H2XaMiiJvKMcx0dEwNDrhgFHmCRLAwMirg=";
-  };
-
-  patches = [
-    # https://github.com/instrumenta/kubeval/pull/346
-    (fetchpatch {
-      name = "bump-golang.org/x/sys.patch";
-      url = "https://github.com/instrumenta/kubeval/commit/d64502b04d9e1b85fd3d5509049adb50f3e39954.patch";
-      sha256 = "sha256-S/lgwdykFLU2QZRW927fgCPxaIAMK3vSqmH08pXBQxM=";
-    })
-  ];
-
-  vendorHash = "sha256-R/vVrLsVSA9SGra4ytoHlQkPaIgQaj/XdivcQp8xjSM=";
-
-  doCheck = false;
-
-  meta = {
-    description = "Validate your Kubernetes configuration files";
-    mainProgram = "kubeval";
-    homepage = "https://github.com/instrumenta/kubeval";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      johanot
-      nicknovitski
-    ];
-  };
-}
diff --git a/pkgs/by-name/ku/kubeval/package.nix b/pkgs/by-name/ku/kubeval/package.nix
new file mode 100644
index 000000000000..a27d056d10a9
--- /dev/null
+++ b/pkgs/by-name/ku/kubeval/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  fetchpatch,
+}:
+
+buildGoModule rec {
+  pname = "kubeval";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "instrumenta";
+    repo = "kubeval";
+    rev = "v${version}";
+    sha256 = "sha256-pwJOV7V78H2XaMiiJvKMcx0dEwNDrhgFHmCRLAwMirg=";
+  };
+
+  patches = [
+    # https://github.com/instrumenta/kubeval/pull/346
+    (fetchpatch {
+      name = "bump-golang.org/x/sys.patch";
+      url = "https://github.com/instrumenta/kubeval/commit/d64502b04d9e1b85fd3d5509049adb50f3e39954.patch";
+      sha256 = "sha256-S/lgwdykFLU2QZRW927fgCPxaIAMK3vSqmH08pXBQxM=";
+    })
+  ];
+
+  vendorHash = "sha256-R/vVrLsVSA9SGra4ytoHlQkPaIgQaj/XdivcQp8xjSM=";
+
+  doCheck = false;
+
+  meta = {
+    description = "Validate your Kubernetes configuration files";
+    mainProgram = "kubeval";
+    homepage = "https://github.com/instrumenta/kubeval";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      johanot
+      nicknovitski
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7a41175eee7..0b81f66f30ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9530,8 +9530,6 @@ with pkgs;
     callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
       { };
 
-  kubeval = callPackage ../applications/networking/cluster/kubeval { };
-
   kubectl-convert = kubectl.convert;
 
   kubectl-view-allocations =
