From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/tests/frp: use php84
Date: Fri, 03 Oct 2025 21:51:23 +0000
Message-ID: <448348.patch.4085aba10a9b@nixpkgs.nixlore.dev>
In-Reply-To: <448348@nixpkgs.nixlore.dev>
References: <448348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448348/commits/4085aba10a9b88a33e40da2040cc84e317929b9e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/frp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/frp.nix b/nixos/tests/frp.nix
index 14db56308edc..11a1ce9a78b2 100644
--- a/nixos/tests/frp.nix
+++ b/nixos/tests/frp.nix
@@ -49,7 +49,7 @@
               index = "index.php index.html";
             };
           };
-        phpPackage = pkgs.php81;
+        phpPackage = pkgs.php84;
         enablePHP = true;
       };
 
@@ -78,8 +78,8 @@
     frps.wait_for_open_port(80)
     frpc.wait_for_unit("frp.service")
     response = frpc.succeed("curl -fvvv -s http://127.0.0.1/")
-    assert "PHP Version ${pkgs.php81.version}" in response, "PHP version not detected"
+    assert "PHP Version ${pkgs.php84.version}" in response, "PHP version not detected"
     response = frpc.succeed("curl -fvvv -s http://10.0.0.1/")
-    assert "PHP Version ${pkgs.php81.version}" in response, "PHP version not detected"
+    assert "PHP Version ${pkgs.php84.version}" in response, "PHP version not detected"
   '';
 }
