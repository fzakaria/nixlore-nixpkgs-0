From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/tests/warpgate: test enable all listeners
Date: Fri, 21 Aug 2026 16:00:06 +0000
Message-ID: <555116.patch.5d95c61e4e1d@nixpkgs.nixlore.dev>
In-Reply-To: <555116@nixpkgs.nixlore.dev>
References: <555116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555116/commits/5d95c61e4e1de9f2638ca2f56d360d1ee087a4aa
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/warpgate.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/warpgate.nix b/nixos/tests/warpgate.nix
index 5a0969398c13..d8e2c8e70c1c 100644
--- a/nixos/tests/warpgate.nix
+++ b/nixos/tests/warpgate.nix
@@ -24,6 +24,12 @@
         enable = true;
         settings = {
           http.listen = "[::]:443";
+          ssh.enable = true;
+          rdp.enable = true;
+          vnc.enable = true;
+          mysql.enable = true;
+          postgres.enable = true;
+          kubernetes.enable = true;
         };
       };
     };
@@ -43,6 +49,12 @@
 
     machine3.wait_for_unit("warpgate.service")
     machine3.wait_for_open_port(443)
+    machine3.wait_for_open_port(2222)
+    machine3.wait_for_open_port(3389)
+    machine3.wait_for_open_port(5900)
+    machine3.wait_for_open_port(33306)
+    machine3.wait_for_open_port(55432)
+    machine3.wait_for_open_port(8443)
     machine3.succeed("curl -k --fail https://localhost/@warpgate")
     machine3.shutdown()
   '';
