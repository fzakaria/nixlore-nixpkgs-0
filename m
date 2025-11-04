From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.05] rke2_1_30: mark as vulnerable due to EOL
Date: Tue, 04 Nov 2025 23:08:47 +0000
Message-ID: <458648.patch.cbc182364d2e@nixpkgs.nixlore.dev>
In-Reply-To: <458648@nixpkgs.nixlore.dev>
References: <458648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458648/commits/cbc182364d2e319c509c80021d02227797fbfbba
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL at 2025-06-28
https://www.suse.com/lifecycle#rke2

Not-cherry-picked-because: Package is going to be removed on unstable
---
 .../networking/cluster/rke2/default.nix       | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 33859a1ed1d0..08426215ce5b 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -21,15 +21,21 @@ rec {
         ];
       };
 
-  rke2_1_30 = common (
-    (import ./1_30/versions.nix)
-    // {
-      updateScript = [
-        ./update-script.sh
-        "30"
-      ];
-    }
-  ) extraArgs;
+  rke2_1_30 =
+    (common (
+      (import ./1_30/versions.nix)
+      // {
+        updateScript = [
+          ./update-script.sh
+          "30"
+        ];
+      }
+    ) extraArgs).overrideAttrs
+      {
+        meta.knownVulnerabilities = [
+          "rke2_1_30 has reached end-of-life on 2025-06-28. See https://www.suse.com/lifecycle#rke2"
+        ];
+      };
 
   rke2_1_31 = common (
     (import ./1_31/versions.nix)
