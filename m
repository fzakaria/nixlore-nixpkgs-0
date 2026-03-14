From: "Xerydian" <xerydian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zeronet: Update TOR settings
Date: Sat, 14 Mar 2026 11:41:05 +0000
Message-ID: <499802.patch.dc83a880ab43@nixpkgs.nixlore.dev>
In-Reply-To: <499802@nixpkgs.nixlore.dev>
References: <499802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499802/commits/dc83a880ab439c8bf819a80cc35e5b046c15fc02
X-GitHub-Login: xerydian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zeronet.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index 9dc737bd7d0d..920885bfd4cc 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -96,13 +96,13 @@ with lib;
   config = mkIf cfg.enable {
     services.tor = mkIf cfg.tor {
       enable = true;
-      controlPort = 9051;
 
-      extraConfig = ''
-        CacheDirectoryGroupReadable 1
-        CookieAuthentication 1
-        CookieAuthFileGroupReadable 1
-      '';
+      settings = {
+        ControlPort = 9051;
+        CacheDirectoryGroupReadable = true;
+        CookieAuthentication = true;
+        CookieAuthFileGroupReadable = true;
+      };
     };
 
     systemd.services.zeronet = {
