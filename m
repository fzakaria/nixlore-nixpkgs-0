From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.i18n: copy locale.conf files to $out for debugging
Date: Sun, 09 Nov 2025 09:44:28 +0000
Message-ID: <460010.patch.7ca61f5326e0@nixpkgs.nixlore.dev>
In-Reply-To: <460010@nixpkgs.nixlore.dev>
References: <460010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460010/commits/7ca61f5326e067084bb21a3f7967186b1df68f3b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/i18n.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/i18n.nix b/nixos/tests/i18n.nix
index 910320a2d41e..77f0cc579d5d 100644
--- a/nixos/tests/i18n.nix
+++ b/nixos/tests/i18n.nix
@@ -54,5 +54,16 @@
       };
     };
   };
-  testScript = { nodes, ... }: "";
+  testScript =
+    { nodes, ... }:
+    lib.pipe nodes [
+      builtins.attrNames
+      (map (node: ''
+        ${node}.copy_from_vm(
+            ${node}.succeed("readlink -f /etc/locale.conf").strip(),
+            "${node}"
+        )
+      ''))
+      (lib.concatStringsSep "\n")
+    ];
 }
