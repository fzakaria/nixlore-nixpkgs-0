From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.05] rke2_1_31: mark as vulnerable due to EOL
Date: Wed, 05 Nov 2025 00:56:11 +0000
Message-ID: <458669.patch.9c4176f78d4a@nixpkgs.nixlore.dev>
In-Reply-To: <458669@nixpkgs.nixlore.dev>
References: <458669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458669/commits/9c4176f78d4a27359d8fb79a30c28f023e191703
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL at 2025-10-28
https://www.suse.com/lifecycle#rke2

Not-cherry-picked-because: Package is going to be removed on unstable
---
 .../networking/cluster/rke2/default.nix       | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 33859a1ed1d0..972bcf34fe2e 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -31,15 +31,21 @@ rec {
     }
   ) extraArgs;
 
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
+        meta.knownVulnerabilities = [
+          "rke2_1_31 has reached end-of-life on 2025-10-28. See https://www.suse.com/lifecycle#rke2"
+        ];
+      };
 
   rke2_1_32 = common (
     (import ./1_32/versions.nix)
