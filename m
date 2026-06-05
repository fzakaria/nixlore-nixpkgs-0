From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klog-rs: 0.5.1 -> 0.6.0
Date: Fri, 05 Jun 2026 13:05:43 +0000
Message-ID: <528411.patch.142ae7dd6979@nixpkgs.nixlore.dev>
In-Reply-To: <528411@nixpkgs.nixlore.dev>
References: <528411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528411/commits/142ae7dd6979abeecda224ff7651c5f0c43fbe3a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/tobifroe/klog/compare/0.5.1...0.6.0
changelog: https://github.com/tobifroe/klog/releases/tag/0.6.0
---
 pkgs/by-name/kl/klog-rs/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/kl/klog-rs/package.nix b/pkgs/by-name/kl/klog-rs/package.nix
index 842e78c09578..1dc5bde22e3a 100644
--- a/pkgs/by-name/kl/klog-rs/package.nix
+++ b/pkgs/by-name/kl/klog-rs/package.nix
@@ -7,26 +7,34 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "klog-rs";
-  version = "0.5.1";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tobifroe";
     repo = "klog";
-    rev = finalAttrs.version;
-    hash = "sha256-VyUUzhVwJ1tNLICXwy7f85queH+pn4vL5HTL8IHcQ7w=";
+    tag = finalAttrs.version;
+    hash = "sha256-9NYtT4psGaWBVpwprpAdzEaWrmDRRnI1UDVD3Quzj6g=";
   };
 
-  cargoHash = "sha256-KJxssCN9/WoRR1Cv67CK5muVy+cqEEfzSioQtptplQs=";
-  checkFlags = [
+  cargoHash = "sha256-sDjNJAOFW+0wRN9CCDZRj1q0juczugLibst7ys/mERc=";
+
+  checkFlags = map (t: "--skip=${t}") [
     # this integration test depends on a running kubernetes cluster
-    "--skip=k8s::tests::test_get_pod_list"
-    "--skip=k8s::tests::test_get_pod_list_for_resource"
+    "k8s::tests::test_get_pod_list"
+    "k8s::tests::test_get_pod_list_for_resource"
+    "tests::test_active_pods_tracking"
+    "tests::test_pod_manager_clone"
+    "tests::test_pod_manager_creation"
+    "tests::test_refresh_interval_zero_disables_refresh"
+    "tests::test_start_pod_logs_spawns_task"
   ];
 
   meta = {
     description = "Tool to tail logs of multiple Kubernetes pods simultaneously";
     homepage = "https://github.com/tobifroe/klog";
-    changelog = "https://github.com/tobifroe/klog/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/tobifroe/klog/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "klog";
     maintainers = with lib.maintainers; [ tobifroe ];
