From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.11] k3s_1_31: mark as vulnerable due to EOL
Date: Wed, 10 Dec 2025 13:23:02 +0000
Message-ID: <469591.patch.f40e735bae66@nixpkgs.nixlore.dev>
In-Reply-To: <469591@nixpkgs.nixlore.dev>
References: <469591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469591/commits/f40e735bae667cd769252d4fe79ad11152fb05f1
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s follows Kubernetes' release schedule, see
https://kubernetes.io/releases/patch-releases/#non-active-branch-history

Not-cherry-picked-because: Package is removed on unstable
---
 .../networking/cluster/k3s/default.nix        | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index aac1f555d094..a3ebad24e192 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -12,15 +12,19 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 {
-  k3s_1_31 = common (
-    (import ./1_31/versions.nix)
-    // {
-      updateScript = [
-        ./update-script.sh
-        "31"
-      ];
-    }
-  ) extraArgs;
+  k3s_1_31 =
+    (common (
+      (import ./1_31/versions.nix)
+      // {
+        updateScript = [
+          ./update-script.sh
+          "31"
+        ];
+      }
+    ) extraArgs).overrideAttrs
+      {
+        meta.knownVulnerabilities = [ "k3s_1_31 has reached end-of-life on 2025-11-11" ];
+      };
 
   k3s_1_32 = common (
     (import ./1_32/versions.nix)
