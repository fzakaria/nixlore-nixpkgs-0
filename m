From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-view-allocations: move to by-name
Date: Sat, 19 Sep 2026 05:45:19 +0000
Message-ID: <564790.patch.688a4a53f161@nixpkgs.nixlore.dev>
In-Reply-To: <564790@nixpkgs.nixlore.dev>
References: <564790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564790/commits/688a4a53f1614ee5170829c1193f0e85283f9632
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../kubectl-view-allocations/default.nix      | 32 -----------------
 .../ku/kubectl-view-allocations/package.nix   | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
 create mode 100644 pkgs/by-name/ku/kubectl-view-allocations/package.nix

diff --git a/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix b/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
deleted file mode 100644
index 6692697c2cb4..000000000000
--- a/pkgs/applications/networking/cluster/kubectl-view-allocations/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "kubectl-view-allocations";
-  version = "3.0.2";
-
-  src = fetchFromGitHub {
-    owner = "davidB";
-    repo = "kubectl-view-allocations";
-    tag = version;
-    hash = "sha256-/rtHY5vgurdl9BviyLdZ/8Rii4OCRTZYRl8OXriD8NM=";
-  };
-
-  cargoHash = "sha256-iK6oCAvFuZV7KAHHpFfxCIC5Gv7VpDIcPbBgaNLLfgM=";
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    description = "kubectl plugin to list allocations (cpu, memory, gpu,... X utilization, requested, limit, allocatable,...)";
-    homepage = "https://github.com/davidB/kubectl-view-allocations";
-    license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [ mrene ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ku/kubectl-view-allocations/package.nix b/pkgs/by-name/ku/kubectl-view-allocations/package.nix
new file mode 100644
index 000000000000..cdbbe7ed0254
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-view-allocations/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kubectl-view-allocations";
+  version = "3.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "davidB";
+    repo = "kubectl-view-allocations";
+    tag = finalAttrs.version;
+    hash = "sha256-/rtHY5vgurdl9BviyLdZ/8Rii4OCRTZYRl8OXriD8NM=";
+  };
+
+  cargoHash = "sha256-iK6oCAvFuZV7KAHHpFfxCIC5Gv7VpDIcPbBgaNLLfgM=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "kubectl plugin to list allocations (cpu, memory, gpu,... X utilization, requested, limit, allocatable,...)";
+    homepage = "https://github.com/davidB/kubectl-view-allocations";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ mrene ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..f58acc2b076c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8767,10 +8767,6 @@ with pkgs;
 
   kubectl-convert = kubectl.convert;
 
-  kubectl-view-allocations =
-    callPackage ../applications/networking/cluster/kubectl-view-allocations
-      { };
-
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
