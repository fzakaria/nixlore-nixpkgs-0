From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.photoprism: fix secret
Date: Sun, 02 Nov 2025 07:34:59 +0000
Message-ID: <457732.patch.86417f073780@nixpkgs.nixlore.dev>
In-Reply-To: <457732@nixpkgs.nixlore.dev>
References: <457732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457732/commits/86417f073780ed4d7701fa9bfea2ac31b65e6ca9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/photoprism.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/photoprism.nix b/nixos/tests/photoprism.nix
index e4cdfeb43331..505bb6fd249d 100644
--- a/nixos/tests/photoprism.nix
+++ b/nixos/tests/photoprism.nix
@@ -10,11 +10,14 @@
         enable = true;
         port = 8080;
         originalsPath = "/media/photos/";
-        passwordFile = pkgs.writeText "password" "secret";
+        passwordFile = "/etc/photoprism-password";
+      };
+      environment = {
+        etc."photoprism-password".text = "secret";
+        extraInit = ''
+          mkdir -p /media/photos
+        '';
       };
-      environment.extraInit = ''
-        mkdir -p /media/photos
-      '';
     };
 
   testScript = ''
