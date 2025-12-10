From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.11] rke2_1_31: mark as vulnerable due to EOL
Date: Wed, 10 Dec 2025 13:15:31 +0000
Message-ID: <469588.patch.679c272e0657@nixpkgs.nixlore.dev>
In-Reply-To: <469588@nixpkgs.nixlore.dev>
References: <469588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469588/commits/679c272e0657b863c9114fb77e2b0ccded6b5082
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RKE2 follows Kubernetes' release schedule, see
https://kubernetes.io/releases/patch-releases/#non-active-branch-history

Not-cherry-picked-because: Package is removed on unstable
---
 .../networking/cluster/rke2/default.nix       | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 91ec86ba707e..ca24152930dc 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,15 +5,19 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 rec {
-  rke2_1_31 = common (
-    (import ./1_31/versions.nix)
-    // {
-      updateScript = [
-        ./update-script.sh
-        "31"
-      ];
-    }
-  ) extraArgs;
+  rke2_1_31 =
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
+        meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life on 2025-11-11" ];
+      };
 
   rke2_1_32 = common (
     (import ./1_32/versions.nix)
